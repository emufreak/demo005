#include "effect1.h"

#define BC0F_LINE_EOR ((ABNC | NABC | NANBC) | (SRCA | SRCC | DEST))

#define BPL1PTH_COPPER_OFFSET 3
#define BPL1PTL_COPPER_OFFSET 5

#define EFF1_FILL 325
#define EFF1_END 323
#define EFF1_PIXEL 322
#define EFF1_LINE 324
#define EFF1_SHAPE_END 321

UWORD eff1_data[] = {
    EFF1_LINE, EFF1_FILL,
        10, 110, 100, 120, 110, 200, 20, 190, 10, 110,
    EFF1_SHAPE_END,
    EFF1_LINE, EFF1_FILL,
        50, 50, 80, 40, 90, 10, 100, 40, 130, 50, 100, 60, 90, 90, 80, 60, 50, 50,
    EFF1_SHAPE_END,
    EFF1_END};

__attribute__((always_inline)) inline short MouseLeft() { return !((*(volatile UBYTE *)0xbfe001) & 64); }
__attribute__((always_inline)) inline short MouseRight() { return !((*(volatile UWORD *)0xdff016) & (1 << 10)); }

#define eff1_swapr(a, b) \
  asm ("exg %0,%1" : "+r" (a), "+r" (b))

static inline short rorw(short val, short count) {
  asm("ror.w %[count],%[val]"
      : [val] "+d" (val)
      : [count] "dI" (count));
  return val;
}

volatile ULONG *eff1_screenBuffer[2];
volatile ULONG *eff1_scratchPad;


UWORD eff1_copperList[] __attribute__((section(".MEMF_CHIP"))) = {
    BPLCON0, 0x1200,
    BPL1PTH, 0,
    BPL1PTL, 0,
    DDFSTART, DDFSTART_VAL,
    DDFSTOP, DDFSTOP_VAL,
    DIWSTART, DIWSTART_VAL,
    DIWSTOP, DIWSTOP_VAL,
    COLOR00, 0x0,
    COLOR01, 0xfff,
    0xffff, 0xfffe};

void eff1_run()
{

    KPrintF("Effect001 started!\n");

    eff1_initDisplay();

    while (1)
    {
        eff1_loop();
    }

    eff1_cleanUp();
}

void eff1_initDisplay()
{
    eff1_screenBuffer[0] = eff1_initScreenBuffer(0x0);
    eff1_screenBuffer[1] = eff1_initScreenBuffer(0x0);
    eff1_scratchPad = eff1_initScreenBuffer(0x0);

    debug_register_bitmap(eff1_screenBuffer[0], "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    debug_register_bitmap(eff1_screenBuffer[1], "screenbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    debug_register_bitmap(eff1_scratchPad, "scratchpad.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);

    eff1_setCopper();
}

ULONG *eff1_initScreenBuffer(ULONG pattern)
{
    ULONG *screenbuffer = sup_allocVec(EFF1_BPLSIZE * EFF1_BPLDEPTH, MEMF_CHIP);

    sup_fillLong((ULONG *)screenbuffer, pattern, EFF1_BPLHEIGHT * EFF1_BPLDEPTH, EFF1_BPLWIDTH / 4, 0);

    return screenbuffer;
}

void eff1_setCopper()
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;
    UWORD highword = (ULONG)eff1_screenBuffer[0] >> 16;
    UWORD lowword = (ULONG)eff1_screenBuffer[0] & 0xffff;

    eff1_copperList[BPL1PTH_COPPER_OFFSET] = highword;
    eff1_copperList[BPL1PTL_COPPER_OFFSET] = lowword;
    custom->cop1lc = (ULONG)eff1_copperList;
}

WORD testcoords[] = {
    120,120,150,200
};

void eff1_loop()
{
    sup_waitVBL();
    eff1_clear();
    eff1_draw();
    eff1_checkScreen();
    eff1_swapbuffer();
    KPrintF("Effect001 loop!\n");
}

void eff1_clear()
{
    eff1_clearRegion( (UWORD *) eff1_screenBuffer[1]);
    eff1_clearRegion( (UWORD *) eff1_scratchPad);
}

void eff1_clearRegion( UWORD *cleartarget)
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;
    WaitBlit();

    custom->bltadat = 0x0000;
    custom->bltafwm = 0xffff;
    custom->bltalwm = 0xffff;
    custom->bltdmod = 0;

    custom->bltcon0 = 0x1f0;
    custom->bltcon1 = 0;

    custom->bltdpt = cleartarget;
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
}

void eff1_swapbuffer()
{
    ULONG tmp = (ULONG)eff1_screenBuffer[0];
    eff1_screenBuffer[0] = eff1_screenBuffer[1];
    eff1_screenBuffer[1] = (ULONG *)tmp;

    eff1_setCopper();
}

void eff1_draw()
{
    UWORD *currentshape = eff1_data;

    while (currentshape[0] != EFF1_END)
        currentshape = eff1_drawShape(currentshape);
}

UWORD *eff1_drawShape(UWORD *currentshape)
{

    switch( currentshape[0])
    {
        case EFF1_PIXEL:
            return eff1_drawPixels(&currentshape[1]);

        case EFF1_LINE:
            return eff1_drawLines(&currentshape[1]);
    }
}

UWORD *eff1_drawPixels(UWORD *currentpixel)
{

    while (currentpixel[0] != EFF1_SHAPE_END)
    {
        eff1_drawPixel(currentpixel[0], currentpixel[1]);
        currentpixel += 2;
    }

    return ++currentpixel;
}


void eff1_drawPixel(UWORD x, UWORD y)
{

    UWORD lineoffset = EFF1_BPLWIDTH * y;
    UWORD xoffset = x / 8;
    UWORD xshift = x - xoffset * 8;

    UBYTE *pixelmemlocation = (UBYTE *)eff1_screenBuffer[1] + lineoffset + xoffset;
    *pixelmemlocation = *pixelmemlocation | (0x80 >> xshift);
}

UWORD *eff1_drawLines(UWORD *currentpixel)
{
    BOOL fill = FALSE;
    UWORD *target;

    if(currentpixel[0] == EFF1_FILL)
    {
        fill = TRUE;
        target = (UWORD *) eff1_scratchPad;
        currentpixel++;
    }
    else
    {
        target = (UWORD *) eff1_screenBuffer[1];
    }

    while (currentpixel[2] != EFF1_SHAPE_END)
    {
        eff1_drawLine(&currentpixel[0], target);
        currentpixel += 2;
    }
    currentpixel += 3;

    if(fill == TRUE)
    {
        eff1_fill();
    }

    return currentpixel;
}

void eff1_drawLine(UWORD *coords, UWORD *dst)
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    static UWORD __attribute__((section(".MEMF_CHIP"))) dumpfirstpixel;   // or your toolchain's chip RAM attribute

    WORD bltcon0, bltcon1, bltsize, bltbmod, bltamod;
    WORD dmin, dmax, derr, offset;
    WORD bltapt;

    WORD x0 = *coords++;
    WORD y0 = *coords++;
    WORD x1 = *coords++;
    WORD y1 = *coords++;

    if (y0 == y1)
        return;

    if (y0 > y1)
    {
        eff1_swapr(x0, x1);
        eff1_swapr(y0, y1);
    }

    dmax = x1 - x0;
    if (dmax < 0)
        dmax = -dmax;

    dmin = y1 - y0;
    if (dmax >= dmin)
    {
        if (x0 >= x1)
            bltcon1 = AUL | SUD | LINEMODE | ONEDOT;
        else
            bltcon1 = SUD | LINEMODE | ONEDOT;
    }
    else
    {
        if (x0 >= x1)
            bltcon1 = SUL | LINEMODE | ONEDOT;
        else
            bltcon1 = LINEMODE | ONEDOT;
        eff1_swapr(dmax, dmin);
    }

    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;

    bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    bltcon1 |= rorw(x0 & 15, 4);

    dmin <<= 1;
    derr = dmin - dmax;
    if (derr < 0)
        bltcon1 |= SIGNFLAG;

    bltamod = derr - dmax;
    bltbmod = dmin;
    bltsize = (dmax << 6) + 66;
    bltapt = derr;

    WaitBlit();

    custom->bltadat = 0x8000;
    custom->bltafwm = 0xffff;
    custom->bltalwm = 0xffff;
    custom->bltcmod = 40;
    custom->bltdmod = 40;

    custom->bltcon0 = bltcon0;
    custom->bltcon1 = bltcon1;
    custom->bltapt = (void *)bltapt;
    custom->bltbmod = bltbmod;
    custom->bltamod = bltamod;
    custom->bltcpt = (UBYTE *)dst + offset;
    custom->bltdpt = (UBYTE *)dumpfirstpixel;
    custom->bltsize = bltsize;
}

void eff1_fill()
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    WaitBlit();

    custom->bltafwm = 0xffff;
    custom->bltalwm = 0xffff;
    custom->bltamod = 0;
    custom->bltdmod = 0;
    custom->bltcon0 = 0x9f0;
    custom->bltcon1 = 0xa;
    custom->bltapt = (APTR) eff1_scratchPad+EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
    custom->bltdpt = (APTR) eff1_screenBuffer[1] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
}

void eff1_checkScreen()
{
    if (!sup_checkMemory(eff1_screenBuffer[0]))
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
    }
    if (!sup_checkMemory(eff1_screenBuffer[1]))
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer2");
    }
}

void eff1_cleanUp()
{
    sup_freeVec(eff1_screenBuffer[0]);
    sup_freeVec(eff1_screenBuffer[1]);
}