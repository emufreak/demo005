#include <proto/exec.h>
#include "support/amiga.h"

#define EFF1_BPLSIZE   EFF1_BPLWIDTH*EFF1_BPLHEIGHT
#define EFF1_BPLWIDTH  40
#define EFF1_BPLHEIGHT 256
#define EFF1_BPLDEPTH  1

void eff1_checkScreen();
void eff1_cleanUp();
void eff1_clear();
void eff1_clearRegion( UWORD *cleartarget);
void eff1_draw();
void eff1_drawLine( UWORD *coordinates, UWORD *dst);
UWORD *eff1_drawLines(UWORD *currentpixel);
void eff1_drawPixel(  UWORD x, UWORD y);
UWORD *eff1_drawPixels(UWORD *currentpixel);
UWORD *eff1_drawShape( UWORD *currentshape);
void eff1_fill();
void eff1_initDisplay();
ULONG *eff1_initScreenBuffer(ULONG pattern);
void eff1_swapbuffer();
void eff1_swapr( UWORD a, UWORD b);
void eff1_setCopper();
void eff1_loop();
void eff1_run();
