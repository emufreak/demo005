#include "effect1.h"

#define CHECK_BIT(var,pos) ((var) & (1<<(pos)))
#define BC0F_LINE_EOR ((ABNC | NABC | NANBC) | (SRCA | SRCC | DEST))

#define BPL1PTH_COPPER_OFFSET 3
#define BPL1PTL_COPPER_OFFSET 5

#define EFF1_FILL 325
#define EFF1_END 323
#define EFF1_LINE 324
#define EFF1_QBEZIER 322
#define EFF1_SHAPE_END 321

UWORD eff1_data[] = {
    EFF1_QBEZIER,
        50, 88, 5, 60,
        5, 34, 5, 8,
        27, 8, 40, 8,
        50, 22, 60, 8,
        73, 8, 95, 8,
        95, 34, 95, 60,
        50, 88,
    EFF1_SHAPE_END,
    EFF1_END};

UWORD eff1_ZoomFactor = 512;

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

volatile ULONG *eff1_dumpyard;
volatile ULONG *eff1_linedrawbuffer[2];
volatile ULONG *eff1_screenBuffer;
volatile BOOL eff1_clearstarted;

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
    eff1_screenBuffer = eff1_initScreenBuffer(0x0);
    eff1_dumpyard = eff1_initScreenBuffer(0x0);
    eff1_linedrawbuffer[0] = eff1_initScreenBuffer(0x0);
    eff1_linedrawbuffer[1] = eff1_initScreenBuffer(0x0);

    debug_register_bitmap(eff1_screenBuffer, "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    debug_register_bitmap(eff1_dumpyard, "dumpyard.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    debug_register_bitmap(eff1_linedrawbuffer[0], "linedrawbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    debug_register_bitmap(eff1_linedrawbuffer[1], "linedrawbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);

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
    UWORD highword = (ULONG)eff1_screenBuffer >> 16;
    UWORD lowword = (ULONG)eff1_screenBuffer & 0xffff;

    eff1_copperList[BPL1PTH_COPPER_OFFSET] = highword;
    eff1_copperList[BPL1PTL_COPPER_OFFSET] = lowword;
    custom->cop1lc = (ULONG)eff1_copperList;
}

BOOL eff1_MakeBigger = TRUE;

void eff1_loop()
{
    sup_waitVBL();
    eff1_fill();
    eff1_clearstarted = FALSE;
    eff1_draw();
    eff1_checkScreen();
    eff1_swapbuffer();

    if( eff1_MakeBigger && eff1_ZoomFactor < 512)
    {
        eff1_ZoomFactor += 1;
        if(eff1_ZoomFactor == 512)
        {
            eff1_MakeBigger = FALSE;
        }
    }
    else if(eff1_ZoomFactor > 10)
    {
        eff1_ZoomFactor -= 1;
    }
    else
    {
        eff1_MakeBigger = TRUE;
        eff1_ZoomFactor += 1;
    }






    KPrintF("Effect001 loop!\n");
}

void eff1_clear()
{
    eff1_clearRegion( (UWORD *) eff1_linedrawbuffer[1]);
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
    ULONG tmp = (ULONG)eff1_linedrawbuffer[0];
    eff1_linedrawbuffer[0] = (ULONG *)eff1_linedrawbuffer[1];
    eff1_linedrawbuffer[1] = (ULONG *)tmp;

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

    if( !eff1_clearstarted)
    {
        WaitBlit();
        eff1_clear();
        eff1_clearstarted = TRUE;
    }

    eff1_prepareLineBlit();
    for(int i=0; i<eff1_lineCount;i++)
    {
        eff1_blitLine( &eff1_lineBlits[i] );
    }
}

UWORD *eff1_prepareShape(UWORD *currentshape)
{

    volatile struct Custom *custom = (struct Custom *)0xdff000;
    UWORD *cursor = currentshape;

    switch( cursor[0])
    {
        case EFF1_LINE:
            cursor++;
            while (cursor[2] != EFF1_SHAPE_END)
            {
                cursor = eff1_prepareLines(cursor);
            }
            break;

        case EFF1_QBEZIER:
            cursor++;
            while (cursor[2] != EFF1_SHAPE_END)
            {
                cursor = eff1_prepareQBezier(cursor);
            }
            break;
    }

    cursor += 3;
    return cursor;

}

UWORD eff1_x0;
UWORD eff1_y0;
UWORD eff1_x1;
UWORD eff1_y1;

UWORD *eff1_prepareLines(UWORD *currentpixel)
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    eff1_x0 = currentpixel[0];
    eff1_y0 = currentpixel[1];
    eff1_x1 = currentpixel[2];
    eff1_y1 = currentpixel[3];

    if( eff1_prepareLine(eff1_x0,eff1_y0,eff1_x1,eff1_y1, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
    {
        eff1_lineCount++;
    }

    if( !eff1_clearstarted && !CHECK_BIT(custom->dmaconr, 14))
    {
        eff1_clear();
        eff1_clearstarted = TRUE;
    }

    return currentpixel += 2;
}

ULONG eff1_ax;
ULONG eff1_ay;
ULONG eff1_bx;
ULONG eff1_by;
ULONG eff1_cx;
ULONG eff1_cy;

UWORD *eff1_prepareQBezier(UWORD *cursor)
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    eff1_ax = cursor[0] << 8;
    eff1_ay = cursor[1] << 8;
    eff1_bx = cursor[2] << 8;
    eff1_by = cursor[3] << 8;
    eff1_cx = cursor[4] << 8;
    eff1_cy = cursor[5] << 8;

    eff1_Zoom( eff1_ZoomFactor);

    LONG Ax = eff1_ax - eff1_bx - eff1_bx + eff1_cx;
    LONG Bx = eff1_bx - eff1_ax;
    LONG d1x = ((Bx+Bx)>>2) + (Ax>>4);
    LONG d2x = (Ax+Ax)>>4;

    LONG Ay = eff1_ay - eff1_by - eff1_by + eff1_cy;
    LONG By = eff1_by - eff1_ay;
    LONG d1y = ((By+By)>>2) + (Ay>>4);
    LONG d2y = (Ay+Ay)>>4;

    LONG startxexpanded = eff1_ax;
    LONG startyexpanded = eff1_ay;
    LONG targetxexpanded = eff1_ax;
    LONG targetyexpanded = eff1_ay;

    for(int i=0;i<4;i++)
    {
        targetxexpanded += d1x;
        d1x += d2x;

        targetyexpanded += d1y;
        d1y += d2y;

        UWORD startx = startxexpanded >> 8;
        UWORD starty = startyexpanded >> 8;
        UWORD targetx = targetxexpanded >> 8;
        UWORD targety = targetyexpanded >> 8;

        if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
        {
            eff1_lineCount++;
        }
        startxexpanded = targetxexpanded;
        startyexpanded  = targetyexpanded;
    }

    if( !eff1_clearstarted && !CHECK_BIT(custom->dmaconr, 14))
    {
        eff1_clear();
        eff1_clearstarted = TRUE;
    }

    cursor += 4;
    return cursor;
}

void eff1_Zoom(UWORD zoomfactor)
{
    eff1_ax = (eff1_ax * zoomfactor) >> 8;
    eff1_ay = (eff1_ay * zoomfactor) >> 8;
    eff1_bx = (eff1_bx * zoomfactor) >> 8;
    eff1_by = (eff1_by * zoomfactor) >> 8;
    eff1_cx = (eff1_cx * zoomfactor) >> 8;
    eff1_cy = (eff1_cy * zoomfactor) >> 8;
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

BOOL eff1_prepareLine(UWORD x0, UWORD y0, UWORD x1, UWORD y1, UWORD *dst, struct eff1_lineBlit *currentLine)
{

    WORD dmin, dmax, derr, offset;

    if (y0 == y1)
        return FALSE;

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

    return TRUE;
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
    custom->bltapt = (APTR) eff1_linedrawbuffer[0] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
    custom->bltdpt = (APTR) eff1_screenBuffer +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
}

void eff1_checkScreen()
{
    if (!sup_checkMemory(eff1_screenBuffer))
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
    }
    if (!sup_checkMemory(eff1_dumpyard))
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
    }
    if (!sup_checkMemory(eff1_linedrawbuffer[0]))
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
    }
    if (!sup_checkMemory(eff1_linedrawbuffer[1]))
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
    }
}

void eff1_cleanUp()
{
    sup_freeVec(eff1_screenBuffer);
    sup_freeVec(eff1_dumpyard);
    sup_freeVec(eff1_linedrawbuffer);
}