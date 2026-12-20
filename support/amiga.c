#include <proto/exec.h>
#include <proto/dos.h>
#include <proto/graphics.h>
#include <graphics/gfxbase.h>
#include <graphics/view.h>
#include <exec/execbase.h>
#include <graphics/gfxmacros.h>
#include <hardware/custom.h>
#include <hardware/dmabits.h>
#include <hardware/intbits.h>

#include "gcc8_c.h"
#include "amiga.h"

APTR sup_allocVec( ULONG bytesize, ULONG requirements ) {
    ULONG *retval = AllocMem( bytesize+12, requirements );


    if( retval == 0) {
        KPrintF("sup_AllocVec: Allocation of ram failed. Reboot recommended\n", 40);
        Exit(1);
    }

    retval[0] = 0xDEADBEEF;
    retval[1] = bytesize;
    retval += 2;

    ULONG *endmarker = (ULONG *) ( (UBYTE *) retval + bytesize);
    *endmarker = 0xBEEFDEAD;

    return retval;
}

BOOL sup_checkMemory( APTR memptr)  {
    memptr -= 8;
    ULONG *memory = memptr;

    if(*memory != 0xDEADBEEF) {
        return FALSE;
    }
    ULONG length = memory[1];
    memory += length/4 + 2;
    if(*memory != 0xBEEFDEAD) {
        return FALSE;
    }

    return TRUE;
}

//vblank begins at vpos 312 hpos 1 and ends at vpos 25 hpos 1
//vsync begins at line 2 hpos 132 and ends at vpos 5 hpos 18
void sup_waitVBL() {
	debug_start_idle();
	while (1) {
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
		vpos&=0x1ff00;
		if (vpos!=(301<<8))
			break;
	}
	while (1) {
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
		vpos&=0x1ff00;
		if (vpos==(301<<8))
			break;
	}
	debug_stop_idle();
}

void sup_fillLong( ULONG *target, ULONG pattern, ULONG lines,
                                            ULONG linelength, ULONG mod ) {
  for( ULONG i=0;i<lines; i++) {
    for( ULONG i2=0;i2<linelength;i2++)
      *target++ = pattern;
    target += mod;
  }
}

void sup_freeVec( APTR memptr ) {
    if( memptr == 0) {
        KPrintF("CstFreeVec: Attempt to free NULL pointer\n", 36);
        return;
    }

    ULONG *startmarker = memptr - 8;
    ULONG *cursor = startmarker;
    ULONG *endmarker = startmarker;
    ULONG length = 0;
    if( *startmarker != 0xDEADBEEF ) {
        KPrintF("sup_freeVec: Memory corruption detected\n");
    } else {

        *cursor++ = 0x12345678;

        length = *cursor++;
        endmarker = cursor + length/4;
        if( *endmarker != 0xBEEFDEAD) {
            KPrintF("sup_freeVec: Memory corruption detected\n", 52);
        } else {
            *endmarker = 0x87654321;
        }
    }

    FreeMem(startmarker, length+12);
}