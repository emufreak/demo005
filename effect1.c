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
    EFF1_LINE,
        10, 110, 100, 120, 110, 200, 20, 190, 10, 110,
    EFF1_SHAPE_END,
    EFF1_LINE,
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
volatile ULONG *eff1_dumpyard;
volatile ULONG *eff1_linedrawbuffer;

UWORD eff1_copperList[] __attribute__((section(".MEMF_CHIP"))) =
{
    BPLCON0, 0x1200,
    BPL1PTH, 0,
    BPL1PTL, 0,
    DDFSTART, DDFSTART_VAL,
    DDFSTOP, DDFSTOP_VAL,
    DIWSTART, DIWSTART_VAL,
    DIWSTOP, DIWSTOP_VAL,
    COLOR00, 0x0,
    COLOR01, 0xfff,
    0xffff, 0xfffe
};

struct eff1_lineBlit eff1_lineBlits[100];
UWORD eff1_lineCount;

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
    eff1_dumpyard = eff1_initScreenBuffer(0x0);
    eff1_linedrawbuffer = eff1_initScreenBuffer(0x0);


    debug_register_bitmap(eff1_screenBuffer[0], "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    debug_register_bitmap(eff1_screenBuffer[1], "screenbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);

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
    UWORD highword = (ULONG)eff1_screenBuffer[1] >> 16;
    UWORD lowword = (ULONG)eff1_screenBuffer[1] & 0xffff;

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
    // ULONG tmp = (ULONG)eff1_screenBuffer[0];
    // eff1_screenBuffer[0] = eff1_screenBuffer[1];
    // eff1_screenBuffer[1] = (ULONG *)tmp;

    eff1_setCopper();
}

void eff1_draw()
{
    UWORD *currentshape = eff1_data;
    eff1_lineCount = 0;

    while (currentshape[0] != EFF1_END)
    {
        currentshape = eff1_prepareShape( currentshape);
    }

    eff1_prepareLineBlit();
    for(int i=0; i<eff1_lineCount;i++)
    {
        eff1_blitLine( &eff1_lineBlits[i] );
    }

    eff1_fill();
}

UWORD *eff1_prepareShape(UWORD *currentshape)
{

    switch( currentshape[0])
    {
        case EFF1_LINE:
            return eff1_prepareLines(&currentshape[1]);
    }
}

UWORD *eff1_prepareLines(UWORD *currentpixel)
{
    while (currentpixel[2] != EFF1_SHAPE_END)
    {
        eff1_prepareLine(&currentpixel[0], (UWORD *) eff1_screenBuffer[1], &eff1_lineBlits[eff1_lineCount]);
        eff1_lineCount++;
        currentpixel += 2;
    }
    currentpixel += 3;

    return currentpixel;
}

/* Must be run the before the fist line is blit and again if the blitter has been used for something else than eff1_blitLine */
void eff1_prepareLineBlit() {
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    WaitBlit();

    custom->bltadat = 0x8000;
    custom->bltafwm = 0xffff;
    custom->bltalwm = 0xffff;
    custom->bltcmod = 40;
    custom->bltdmod = 40;
}

void eff1_prepareLine(UWORD *coords, UWORD *dst, struct eff1_lineBlit *currentLine)
{

    WORD dmin, dmax, derr, offset;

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
            currentLine->bltcon1 = AUL | SUD | LINEMODE | ONEDOT;
        else
            currentLine->bltcon1 = SUD | LINEMODE | ONEDOT;
    }
    else
    {
        if (x0 >= x1)
            currentLine->bltcon1 = SUL | LINEMODE | ONEDOT;
        else
            currentLine->bltcon1 = LINEMODE | ONEDOT;
        eff1_swapr(dmax, dmin);
    }

    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;

    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    currentLine->bltcon1 |= rorw(x0 & 15, 4);

    dmin <<= 1;
    derr = dmin - dmax;
    if (derr < 0)
        currentLine->bltcon1 |= SIGNFLAG;

    currentLine->bltamod = derr - dmax;
    currentLine->bltbmod = dmin;
    currentLine->bltsize = (dmax << 6) + 66;
    currentLine->bltapt = derr;
    currentLine->bltcpt = (APTR) dst + offset;
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
}

/* If this routine fails horribly you might not have run eff1_prepareblitline. */
void eff1_blitLine( struct eff1_lineBlit *currentLine)
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    WaitBlit();

    custom->bltcon0 = currentLine->bltcon0;
    custom->bltcon1 = currentLine->bltcon1;
    custom->bltapt = (void *)currentLine->bltapt;
    custom->bltbmod = currentLine->bltbmod;
    custom->bltamod = currentLine->bltamod;
    custom->bltcpt = currentLine->bltcpt;
    custom->bltdpt = currentLine->bltdpt;
    custom->bltsize = currentLine->bltsize;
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
    custom->bltapt = (APTR) eff1_screenBuffer[1] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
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