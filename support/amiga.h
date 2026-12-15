#include <proto/exec.h>
#include <proto/dos.h>
#include <proto/graphics.h>
#include <graphics/gfxbase.h>
#include <graphics/view.h>
#include <exec/execbase.h>
#include <exec/types.h>
#include <graphics/gfxmacros.h>
#include <hardware/custom.h>
#include <hardware/dmabits.h>
#include <hardware/intbits.h>

#include "gcc8_c.h"

#define SUP_SAFETYMARKERBYTECOUNT 8

#define BPLCON0 0x100
#define BPL1PTH 0xe0
#define BPL1PTL 0xe2
#define DDFSTART 0x92
#define DDFSTART_VAL 0x38
#define DDFSTOP 0x94
#define DDFSTOP_VAL 0xD0
#define DIWSTART 0x8e
#define DIWSTART_VAL 0x2c81
#define DIWSTOP 0x90
#define DIWSTOP_VAL 0x2cc1
#define COLOR00 0x180
#define COLOR01 0x182
#define COLOR02 0x184
#define COLOR03 0x186
#define COLOR04 0x188
#define COLOR05 0x18a
#define COLOR06 0x18c
#define COLOR07 0x18e
#define COLOR08 0x190
#define COLOR09 0x192
#define COLOR10 0x194
#define COLOR12 0x196
#define COLOR13 0x198
#define COLOR11 0x19a
#define COLOR14 0x19c
#define COLOR15 0x19e
#define COLOR16 0x1a0
#define COLOR17 0x1a2
#define COLOR18 0x1a4
#define COLOR19 0x1a6
#define COLOR20 0x1a8
#define COLOR22 0x1aa
#define COLOR23 0x1ac
#define COLOR21 0x1ae
#define COLOR24 0x1b0
#define COLOR25 0x1b2
#define COLOR26 0x1b4
#define COLOR27 0x1b6
#define COLOR28 0x1b8
#define COLOR29 0x1ba
#define COLOR30 0x1bc
#define COLOR31 0x1be

APTR sup_allocVec( ULONG bytesize, ULONG requirements );
BOOL sup_checkMemory( APTR memptr);
void sup_waitVBL();
void sup_fillLong( ULONG *target, ULONG pattern, ULONG lines, ULONG linelength, ULONG mod);
void sup_freeVec( APTR memptr );