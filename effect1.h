#include <proto/exec.h>
#include "support/amiga.h"

#define EFF1_BPLSIZE   EFF1_BPLWIDTH*EFF1_BPLHEIGHT
#define EFF1_BPLWIDTH  40
#define EFF1_BPLHEIGHT 256
#define EFF1_BPLDEPTH  1

struct eff1_lineBlit
{
    UWORD bltcon0;
    UWORD bltcon1;
    ULONG bltapt;
    UWORD bltamod;
    UWORD bltbmod;
    APTR  *bltcpt;
    APTR  *bltdpt;
    UWORD bltsize;
};

void eff1_blitLine( struct eff1_lineBlit *currentLine);
void eff1_checkScreen();
void eff1_cleanUp();
void eff1_clear();
void eff1_clearRegion( UWORD *cleartarget);
void eff1_draw();
void eff1_drawPixel(  UWORD x, UWORD y);
UWORD *eff1_drawPixels(UWORD *currentpixel);
void eff1_fill();
void eff1_initDisplay();
ULONG *eff1_initScreenBuffer(ULONG pattern);
void eff1_loop();
BOOL eff1_prepareLine(UWORD x0, UWORD y0, UWORD x1, UWORD y1, UWORD *dst, struct eff1_lineBlit *currentLine);
UWORD *eff1_prepareLines(UWORD *currentpixel);
void eff1_prepareLineBlit();
UWORD *eff1_prepareQBezier(UWORD *currentpixel);
UWORD *eff1_prepareShape( UWORD *currentshape);
void eff1_run();
void eff1_setCopper();
void eff1_swapbuffer();
void eff1_swapr( UWORD a, UWORD b);
void eff1_Zoom(UWORD zoomfactor);
