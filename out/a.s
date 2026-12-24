
out/a.elf:     file format elf32-m68k


Disassembly of section .text:

00000000 <_start>:
extern void (*__init_array_start[])() __attribute__((weak));
extern void (*__init_array_end[])() __attribute__((weak));
extern void (*__fini_array_start[])() __attribute__((weak));
extern void (*__fini_array_end[])() __attribute__((weak));

__attribute__((used)) __attribute__((section(".text.unlikely"))) void _start() {
       0:	       movem.l d2-d3/a2,-(sp)
	// initialize globals, ctors etc.
	unsigned long count;
	unsigned long i;

	count = __preinit_array_end - __preinit_array_start;
	for (i = 0; i < count; i++)
       4:	       move.l #8192,d0
       a:	       cmpi.l #8192,d0
      10:	,----- beq.s 2e <_start+0x2e>
	count = __preinit_array_end - __preinit_array_start;
      12:	|      move.l d0,d3
      14:	|      subi.l #8192,d3
      1a:	|      asr.l #2,d3
      1c:	|      lea 2000 <eff1_data>,a2
	for (i = 0; i < count; i++)
      22:	|      moveq #0,d2
		__preinit_array_start[i]();
      24:	|  ,-> movea.l (a2)+,a0
      26:	|  |   jsr (a0)
	for (i = 0; i < count; i++)
      28:	|  |   addq.l #1,d2
      2a:	|  |   cmp.l d3,d2
      2c:	|  '-- bcs.s 24 <_start+0x24>

	count = __init_array_end - __init_array_start;
	for (i = 0; i < count; i++)
      2e:	'----> move.l #8192,d0
      34:	       cmpi.l #8192,d0
      3a:	,----- beq.s 58 <_start+0x58>
	count = __init_array_end - __init_array_start;
      3c:	|      move.l d0,d3
      3e:	|      subi.l #8192,d3
      44:	|      asr.l #2,d3
      46:	|      lea 2000 <eff1_data>,a2
	for (i = 0; i < count; i++)
      4c:	|      moveq #0,d2
		__init_array_start[i]();
      4e:	|  ,-> movea.l (a2)+,a0
      50:	|  |   jsr (a0)
	for (i = 0; i < count; i++)
      52:	|  |   addq.l #1,d2
      54:	|  |   cmp.l d3,d2
      56:	|  '-- bcs.s 4e <_start+0x4e>

	main();
      58:	'----> jsr 5e <main>

0000005e <main>:
static void Wait10() { WaitLine(0x10); }
static void Wait11() { WaitLine(0x11); }
static void Wait12() { WaitLine(0x12); }
static void Wait13() { WaitLine(0x13); }

int main() {
      5e:	                                                                                                                                     lea -28(sp),sp
      62:	                                                                                                                                     movem.l d2-d7/a2-a6,-(sp)
	SysBase = *((struct ExecBase**)4UL);
      66:	                                                                                                                                     movea.l 4 <_start+0x4>,a6
      6a:	                                                                                                                                     move.l a6,294a <SysBase>
	custom = (struct Custom*)0xdff000;
      70:	                                                                                                                                     move.l #14675968,2942 <custom>

	// We will use the graphics library only to locate and restore the system copper list once we are through.
	GfxBase = (struct GfxBase *)OpenLibrary((CONST_STRPTR)"graphics.library",0);
      7a:	                                                                                                                                     lea 193d <PutChar+0x109>,a1
      80:	                                                                                                                                     moveq #0,d0
      82:	                                                                                                                                     jsr -552(a6)
      86:	                                                                                                                                     move.l d0,293c <GfxBase>
	if (!GfxBase)
      8c:	      ,----------------------------------------------------------------------------------------------------------------------------- beq.w 129e <main+0x1240>
		Exit(0);

	// used for printing
	DOSBase = (struct DosLibrary*)OpenLibrary((CONST_STRPTR)"dos.library", 0);
      90:	      |                                                                                                                              movea.l 294a <SysBase>,a6
      96:	      |                                                                                                                              lea 194e <PutChar+0x11a>,a1
      9c:	      |                                                                                                                              moveq #0,d0
      9e:	      |                                                                                                                              jsr -552(a6)
      a2:	      |                                                                                                                              move.l d0,2946 <DOSBase>
	if (!DOSBase)
      a8:	,-----|----------------------------------------------------------------------------------------------------------------------------- beq.w 11ae <main+0x1150>
		Exit(0);

	KPrintF("Hello debugger from Amiga!\n");
      ac:	|  ,--|----------------------------------------------------------------------------------------------------------------------------> pea 195a <PutChar+0x126>
      b2:	|  |  |                                                                                                                              jsr 13ec <KPrintF>

	Write(Output(), (APTR)"Hello console!\n", 15);
      b8:	|  |  |                                                                                                                              movea.l 2946 <DOSBase>,a6
      be:	|  |  |                                                                                                                              jsr -60(a6)
      c2:	|  |  |                                                                                                                              movea.l 2946 <DOSBase>,a6
      c8:	|  |  |                                                                                                                              move.l d0,d1
      ca:	|  |  |                                                                                                                              move.l #6518,d2
      d0:	|  |  |                                                                                                                              moveq #15,d3
      d2:	|  |  |                                                                                                                              jsr -48(a6)
	Delay(50);
      d6:	|  |  |                                                                                                                              movea.l 2946 <DOSBase>,a6
      dc:	|  |  |                                                                                                                              moveq #50,d1
      de:	|  |  |                                                                                                                              jsr -198(a6)

	warpmode(1);
      e2:	|  |  |                                                                                                                              pea 1 <_start+0x1>
      e6:	|  |  |                                                                                                                              lea 1516 <warpmode>,a2
      ec:	|  |  |                                                                                                                              jsr (a2)
	// TODO: precalc stuff here

    warpmode(0);
      ee:	|  |  |                                                                                                                              clr.l -(sp)
      f0:	|  |  |                                                                                                                              jsr (a2)
	Forbid();
      f2:	|  |  |                                                                                                                              movea.l 294a <SysBase>,a6
      f8:	|  |  |                                                                                                                              jsr -132(a6)
	SystemADKCON=custom->adkconr;
      fc:	|  |  |                                                                                                                              movea.l 2942 <custom>,a0
     102:	|  |  |                                                                                                                              move.w 16(a0),d0
     106:	|  |  |                                                                                                                              move.w d0,292e <SystemADKCON>
	SystemInts=custom->intenar;
     10c:	|  |  |                                                                                                                              move.w 28(a0),d0
     110:	|  |  |                                                                                                                              move.w d0,2932 <SystemInts>
	SystemDMA=custom->dmaconr;
     116:	|  |  |                                                                                                                              move.w 2(a0),d0
     11a:	|  |  |                                                                                                                              move.w d0,2930 <SystemDMA>
	ActiView=GfxBase->ActiView; //store current view
     120:	|  |  |                                                                                                                              movea.l 293c <GfxBase>,a6
     126:	|  |  |                                                                                                                              move.l 34(a6),292a <ActiView>
	LoadView(0);
     12e:	|  |  |                                                                                                                              suba.l a1,a1
     130:	|  |  |                                                                                                                              jsr -222(a6)
	WaitTOF();
     134:	|  |  |                                                                                                                              movea.l 293c <GfxBase>,a6
     13a:	|  |  |                                                                                                                              jsr -270(a6)
	WaitTOF();
     13e:	|  |  |                                                                                                                              movea.l 293c <GfxBase>,a6
     144:	|  |  |                                                                                                                              jsr -270(a6)
	sup_waitVBL();
     148:	|  |  |                                                                                                                              jsr 172e <sup_waitVBL>
	sup_waitVBL();
     14e:	|  |  |                                                                                                                              jsr 172e <sup_waitVBL>
	OwnBlitter();
     154:	|  |  |                                                                                                                              movea.l 293c <GfxBase>,a6
     15a:	|  |  |                                                                                                                              jsr -456(a6)
	WaitBlit();
     15e:	|  |  |                                                                                                                              movea.l 293c <GfxBase>,a6
     164:	|  |  |                                                                                                                              jsr -228(a6)
	Disable();
     168:	|  |  |                                                                                                                              movea.l 294a <SysBase>,a6
     16e:	|  |  |                                                                                                                              jsr -120(a6)
	custom->intena=0x7fff;//disable all interrupts
     172:	|  |  |                                                                                                                              movea.l 2942 <custom>,a0
     178:	|  |  |                                                                                                                              move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
     17e:	|  |  |                                                                                                                              move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
     184:	|  |  |                                                                                                                              move.w #32767,150(a0)
     18a:	|  |  |                                                                                                                              lea 12(sp),sp
	for(int a=0;a<32;a++)
     18e:	|  |  |                                                                                                                              moveq #0,d1
		custom->color[a]=0;
     190:	|  |  |     ,----------------------------------------------------------------------------------------------------------------------> move.l d1,d0
     192:	|  |  |     |                                                                                                                        addi.l #192,d0
     198:	|  |  |     |                                                                                                                        add.l d0,d0
     19a:	|  |  |     |                                                                                                                        move.w #0,(0,a0,d0.l)
	for(int a=0;a<32;a++)
     1a0:	|  |  |     |                                                                                                                        addq.l #1,d1
     1a2:	|  |  |     |                                                                                                                        moveq #32,d0
     1a4:	|  |  |     |                                                                                                                        cmp.l d1,d0
     1a6:	|  |  |     +----------------------------------------------------------------------------------------------------------------------- bne.s 190 <main+0x132>
	sup_waitVBL();
     1a8:	|  |  |     |                                                                                                                        jsr 172e <sup_waitVBL>
	sup_waitVBL();
     1ae:	|  |  |     |                                                                                                                        jsr 172e <sup_waitVBL>
	if (SysBase->AttnFlags & AFF_68010)
     1b4:	|  |  |     |                                                                                                                        movea.l 294a <SysBase>,a6
     1ba:	|  |  |     |                                                                                                                        btst #0,297(a6)
     1c0:	|  |  |  ,--|----------------------------------------------------------------------------------------------------------------------- beq.w 12ca <main+0x126c>
		vbr = (APTR)Supervisor((ULONG (*)())SupervisorGetVBR);
     1c4:	|  |  |  |  |                                                                                                                        move.l #5052,d7
     1ca:	|  |  |  |  |                                                                                                                        exg d7,a5
     1cc:	|  |  |  |  |                                                                                                                        jsr -30(a6)
     1d0:	|  |  |  |  |                                                                                                                        exg d7,a5
	VBR=GetVBR();
     1d2:	|  |  |  |  |                                                                                                                        move.l d0,2938 <VBR>
	return *(volatile APTR*)(((UBYTE*)VBR)+0x6c);
     1d8:	|  |  |  |  |                                                                                                                        movea.l 2938 <VBR>,a0
     1de:	|  |  |  |  |                                                                                                                        move.l 108(a0),d0
	SystemIrq=GetInterruptHandler(); //store interrupt register
     1e2:	|  |  |  |  |                                                                                                                        move.l d0,2934 <SystemIrq>

	TakeSystem();
	sup_waitVBL();
     1e8:	|  |  |  |  |                                                                                                                        jsr 172e <sup_waitVBL>
	// DEMO
    custom->dmacon = 0x83ff;
     1ee:	|  |  |  |  |                                                                                                                        movea.l 2942 <custom>,a0
     1f4:	|  |  |  |  |                                                                                                                        move.w #-31745,150(a0)
	custom->intena=0xc020;//Enable vblank
     1fa:	|  |  |  |  |                                                                                                                        move.w #-16352,154(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
     200:	|  |  |  |  |                                                                                                                        movea.l 2938 <VBR>,a1
     206:	|  |  |  |  |                                                                                                                        move.l #5058,108(a1)
	SetInterruptHandler((APTR)interruptHandler);
	custom->intena = INTF_SETCLR | INTF_INTEN | INTF_VERTB;
     20e:	|  |  |  |  |                                                                                                                        move.w #-16352,154(a0)

	custom->intreq=(1<<INTB_VERTB);//reset vbl req
     214:	|  |  |  |  |                                                                                                                        move.w #32,156(a0)

#include "controlDemo.h"
#include "effect1.h"

void controlDemo() {
    KPrintF("Control Demo started!\n");
     21a:	|  |  |  |  |                                                                                                                        pea 1986 <PutChar+0x152>
     220:	|  |  |  |  |                                                                                                                        jsr 13ec <KPrintF>
UWORD eff1_lineCount;

void eff1_run()
{

    KPrintF("Effect001 started!\n");
     226:	|  |  |  |  |                                                                                                                        pea 199d <PutChar+0x169>
     22c:	|  |  |  |  |                                                                                                                        jsr 13ec <KPrintF>
    eff1_cleanUp();
}

void eff1_initDisplay()
{
    eff1_screenBuffer = eff1_initScreenBuffer(0x0);
     232:	|  |  |  |  |                                                                                                                        lea 145e <eff1_initScreenBuffer.constprop.0>,a2
     238:	|  |  |  |  |                                                                                                                        jsr (a2)
     23a:	|  |  |  |  |                                                                                                                        move.l d0,291c <eff1_screenBuffer>
    eff1_dumpyard = eff1_initScreenBuffer(0x0);
     240:	|  |  |  |  |                                                                                                                        jsr (a2)
     242:	|  |  |  |  |                                                                                                                        move.l d0,2918 <eff1_dumpyard>
    eff1_linedrawbuffer[0] = eff1_initScreenBuffer(0x0);
     248:	|  |  |  |  |                                                                                                                        jsr (a2)
     24a:	|  |  |  |  |                                                                                                                        move.l d0,2920 <eff1_linedrawbuffer>
    eff1_linedrawbuffer[1] = eff1_initScreenBuffer(0x0);
     250:	|  |  |  |  |                                                                                                                        jsr (a2)
     252:	|  |  |  |  |                                                                                                                        move.l d0,2924 <eff1_linedrawbuffer+0x4>

    debug_register_bitmap(eff1_screenBuffer, "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     258:	|  |  |  |  |                                                                                                                        pea 19b1 <PutChar+0x17d>
     25e:	|  |  |  |  |                                                                                                                        move.l 291c <eff1_screenBuffer>,-(sp)
     264:	|  |  |  |  |                                                                                                                        lea 1680 <debug_register_bitmap.constprop.0>,a2
     26a:	|  |  |  |  |                                                                                                                        jsr (a2)
    debug_register_bitmap(eff1_dumpyard, "dumpyard.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     26c:	|  |  |  |  |                                                                                                                        pea 19c3 <PutChar+0x18f>
     272:	|  |  |  |  |                                                                                                                        move.l 2918 <eff1_dumpyard>,-(sp)
     278:	|  |  |  |  |                                                                                                                        jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[0], "linedrawbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     27a:	|  |  |  |  |                                                                                                                        pea 19d0 <PutChar+0x19c>
     280:	|  |  |  |  |                                                                                                                        move.l 2920 <eff1_linedrawbuffer>,-(sp)
     286:	|  |  |  |  |                                                                                                                        jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[1], "linedrawbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     288:	|  |  |  |  |                                                                                                                        lea 28(sp),sp
     28c:	|  |  |  |  |                                                                                                                        move.l #6628,(sp)
     292:	|  |  |  |  |                                                                                                                        move.l 2924 <eff1_linedrawbuffer+0x4>,-(sp)
     298:	|  |  |  |  |                                                                                                                        jsr (a2)
}

void eff1_setCopper()
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;
    UWORD highword = (ULONG)eff1_screenBuffer >> 16;
     29a:	|  |  |  |  |                                                                                                                        move.l 291c <eff1_screenBuffer>,d0
     2a0:	|  |  |  |  |                                                                                                                        move.l d0,d1
     2a2:	|  |  |  |  |                                                                                                                        clr.w d1
     2a4:	|  |  |  |  |                                                                                                                        swap d1
     2a6:	|  |  |  |  |                                                                                                                        move.w d1,2044 <eff1_copperList+0x6>
    UWORD lowword = (ULONG)eff1_screenBuffer & 0xffff;
     2ac:	|  |  |  |  |                                                                                                                        move.w d0,2048 <eff1_copperList+0xa>

    eff1_copperList[BPL1PTH_COPPER_OFFSET] = highword;
    eff1_copperList[BPL1PTL_COPPER_OFFSET] = lowword;
    custom->cop1lc = (ULONG)eff1_copperList;
     2b2:	|  |  |  |  |                                                                                                                        move.l #8254,dff080 <amiga.c.1a16882c+0xdf518d>
}
     2bc:	|  |  |  |  |                                                                                                                        addq.l #8,sp

BOOL eff1_MakeBigger = TRUE;

void eff1_loop()
{
    sup_waitVBL();
     2be:	|  |  |  |  |  ,-------------------------------------------------------------------------------------------------------------------> jsr 172e <sup_waitVBL>

void eff1_fill()
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    WaitBlit();
     2c4:	|  |  |  |  |  |                                                                                                                     movea.l 293c <GfxBase>,a6
     2ca:	|  |  |  |  |  |                                                                                                                     jsr -228(a6)

    custom->bltafwm = 0xffff;
     2ce:	|  |  |  |  |  |                                                                                                                     move.w #-1,dff044 <amiga.c.1a16882c+0xdf5151>
    custom->bltalwm = 0xffff;
     2d6:	|  |  |  |  |  |                                                                                                                     move.w #-1,dff046 <amiga.c.1a16882c+0xdf5153>
    custom->bltamod = 0;
     2de:	|  |  |  |  |  |                                                                                                                     move.w #0,dff064 <amiga.c.1a16882c+0xdf5171>
    custom->bltdmod = 0;
     2e6:	|  |  |  |  |  |                                                                                                                     move.w #0,dff066 <amiga.c.1a16882c+0xdf5173>
    custom->bltcon0 = 0x9f0;
     2ee:	|  |  |  |  |  |                                                                                                                     move.w #2544,dff040 <amiga.c.1a16882c+0xdf514d>
    custom->bltcon1 = 0xa;
     2f6:	|  |  |  |  |  |                                                                                                                     move.w #10,dff042 <amiga.c.1a16882c+0xdf514f>
    custom->bltapt = (APTR) eff1_linedrawbuffer[0] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     2fe:	|  |  |  |  |  |                                                                                                                     move.l 2920 <eff1_linedrawbuffer>,d0
     304:	|  |  |  |  |  |                                                                                                                     addi.l #10238,d0
     30a:	|  |  |  |  |  |                                                                                                                     move.l d0,dff050 <amiga.c.1a16882c+0xdf515d>
    custom->bltdpt = (APTR) eff1_screenBuffer +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     310:	|  |  |  |  |  |                                                                                                                     move.l 291c <eff1_screenBuffer>,d0
     316:	|  |  |  |  |  |                                                                                                                     addi.l #10238,d0
     31c:	|  |  |  |  |  |                                                                                                                     move.l d0,dff054 <amiga.c.1a16882c+0xdf5161>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     322:	|  |  |  |  |  |                                                                                                                     move.w #16404,dff058 <amiga.c.1a16882c+0xdf5165>
    eff1_clearstarted = FALSE;
     32a:	|  |  |  |  |  |                                                                                                                     move.w #0,2928 <eff1_clearstarted>
    eff1_lineCount = 0;
     332:	|  |  |  |  |  |                                                                                                                     clr.w 2916 <eff1_lineCount>
    while (currentshape[0] != EFF1_END)
     338:	|  |  |  |  |  |                                                                                                                     move.w 2000 <eff1_data>,d0
    UWORD *currentshape = eff1_data;
     33e:	|  |  |  |  |  |                                                                                                                     lea 2000 <eff1_data>,a0
    while (currentshape[0] != EFF1_END)
     344:	|  |  |  |  |  |                                                                                                                     cmpi.w #323,d0
     348:	|  |  |  |  |  |  ,----------------------------------------------------------------------------------------------------------------- beq.w 4c4 <main+0x466>
            while (cursor[2] != EFF1_SHAPE_END)
     34c:	|  |  |  |  |  |  |  ,-------------------------------------------------------------------------------------------------------------> move.w 6(a0),d3
    switch( cursor[0])
     350:	|  |  |  |  |  |  |  |                                                                                                               cmpi.w #322,d0
     354:	|  |  |  |  |  |  |  |                                      ,----------------------------------------------------------------------- beq.w 930 <main+0x8d2>
     358:	|  |  |  |  |  |  |  |                                      |                                                                        cmpi.w #324,d0
     35c:	|  |  |  |  |  |  |  |                                      |     ,----------------------------------------------------------------- bne.w 916 <main+0x8b8>
            cursor++;
     360:	|  |  |  |  |  |  |  |                                      |     |                                                                  addq.l #2,a0
     362:	|  |  |  |  |  |  |  |                                      |     |                                                                  move.l a0,52(sp)
            while (cursor[2] != EFF1_SHAPE_END)
     366:	|  |  |  |  |  |  |  |                                      |     |                                                                  cmpi.w #321,d3
     36a:	|  |  |  |  |  |  |  |                                      |  ,--|----------------------------------------------------------------- beq.w 4b2 <main+0x454>
    eff1_y0 = currentpixel[1];
     36e:	|  |  |  |  |  |  |  |                                      |  |  |                                                           ,----> movea.l 52(sp),a5
     372:	|  |  |  |  |  |  |  |                                      |  |  |                                                           |      movea.w 2(a5),a0
    eff1_y1 = currentpixel[3];
     376:	|  |  |  |  |  |  |  |                                      |  |  |                                                           |      move.w 6(a5),d0
    if( eff1_prepareLine(eff1_x0,eff1_y0,eff1_x1,eff1_y1, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     37a:	|  |  |  |  |  |  |  |                                      |  |  |                                                           |      movea.l 2924 <eff1_linedrawbuffer+0x4>,a3
    if (y0 == y1)
     380:	|  |  |  |  |  |  |  |                                      |  |  |                                                           |      cmp.w a0,d0
     382:	|  |  |  |  |  |  |  |                                      |  |  |           ,-----------------------------------------------|----- beq.w 438 <main+0x3da>
    eff1_x0 = currentpixel[0];
     386:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |      move.w (a5),d1
    if( eff1_prepareLine(eff1_x0,eff1_y0,eff1_x1,eff1_y1, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     388:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |      move.w 2916 <eff1_lineCount>,d6
     38e:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |      moveq #0,d7
     390:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |      move.w d6,d7
    if (y0 > y1)
     392:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |      cmp.w a0,d0
     394:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |  ,-- bcc.s 39a <main+0x33c>
        eff1_swapr(x0, x1);
     396:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |  |   exg d1,d3
        eff1_swapr(y0, y1);
     398:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |  |   exg d0,a0
    dmax = x1 - x0;
     39a:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |  '-> move.w d3,d4
     39c:	|  |  |  |  |  |  |  |                                      |  |  |           |                                               |      sub.w d1,d4
    if (dmax < 0)
     39e:	|  |  |  |  |  |  |  |                                      |  |  |           |     ,-----------------------------------------|----- bmi.w 74c <main+0x6ee>
    dmin = y1 - y0;
     3a2:	|  |  |  |  |  |  |  |                                      |  |  |           |     |                                         |      sub.w a0,d0
    if (dmax >= dmin)
     3a4:	|  |  |  |  |  |  |  |                                      |  |  |           |     |                                         |      cmp.w d0,d4
     3a6:	|  |  |  |  |  |  |  |                                      |  |  |           |  ,--|-----------------------------------------|----- blt.w 758 <main+0x6fa>
        if (x0 >= x1)
     3aa:	|  |  |  |  |  |  |  |                                      |  |  |           |  |  |  ,--------------------------------------|----> cmp.w d3,d1
     3ac:	|  |  |  |  |  |  |  |                                      |  |  |     ,-----|--|--|--|--------------------------------------|----- bcs.w 8a6 <main+0x848>
     3b0:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      moveq #23,d3
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     3b2:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      move.w a0,d2
     3b4:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      muls.w #40,d2
     3b8:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      movea.w d2,a0
     3ba:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      move.w d1,d2
     3bc:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      lsr.w #3,d2
     3be:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      add.w a0,d2
     3c0:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     3c4:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      andi.w #15,d1
  asm("ror.w %[count],%[val]"
     3c8:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     3ca:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      or.w d1,d3
    derr = dmin - dmax;
     3cc:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      add.w d0,d0
     3ce:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      movea.w d0,a2
     3d0:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      suba.w d4,a2
    if (derr < 0)
     3d2:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      clr.w d5
     3d4:	|  |  |  |  |  |  |  |                                      |  |  |     |     |  |  |  |                                      |      cmp.w a2,d5
     3d6:	|  |  |  |  |  |  |  |                                      |  |  |  ,--|-----|--|--|--|--------------------------------------|----- bgt.w 78a <main+0x72c>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     3da:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  ,--|--|--|--|--------------------------------------|----> movea.l d7,a0
     3dc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      adda.l d7,a0
     3de:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      lea (0,a0,d7.l),a1
     3e2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      adda.l a1,a1
     3e4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      adda.l a1,a1
     3e6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      suba.l d7,a1
     3e8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      adda.l a1,a1
     3ea:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      ori.w #2890,d1
     3ee:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.l #8318,d7
     3f4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.w d1,(0,a1,d7.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     3f8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      lea (0,a1,d7.l),a0
     3fc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.w d3,2(a0)
    currentLine->bltamod = derr - dmax;
     400:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      movea.w a2,a1
     402:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      suba.w d4,a1
     404:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.w a1,8(a0)
    currentLine->bltbmod = dmin;
     408:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.w d0,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     40c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      lsl.w #6,d4
     40e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      addi.w #66,d4
     412:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.w d4,20(a0)
    currentLine->bltapt = derr;
     416:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      movea.w a2,a2
     418:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.l a2,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     41c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      movea.w d2,a1
     41e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      lea (0,a1,a3.l),a2
     422:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.l a2,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     426:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      adda.l 2918 <eff1_dumpyard>,a1
     42c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.l a1,16(a0)
        eff1_lineCount++;
     430:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      addq.w #1,d6
     432:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.w d6,2916 <eff1_lineCount>
    if( !eff1_clearstarted && !CHECK_BIT(custom->dmaconr, 14))
     438:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  >--|--|--|--------------------------------------|----> move.w 2928 <eff1_clearstarted>,d0
     43e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  ,-- bne.s 49c <main+0x43e>
     440:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w dff002 <amiga.c.1a16882c+0xdf510f>,d0
     446:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   btst #14,d0
     44a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  +-- bne.s 49c <main+0x43e>
    WaitBlit();
     44c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   movea.l 293c <GfxBase>,a6
     452:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   jsr -228(a6)
    custom->bltadat = 0x0000;
     456:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #0,dff074 <amiga.c.1a16882c+0xdf5181>
    custom->bltafwm = 0xffff;
     45e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #-1,dff044 <amiga.c.1a16882c+0xdf5151>
    custom->bltalwm = 0xffff;
     466:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #-1,dff046 <amiga.c.1a16882c+0xdf5153>
    custom->bltdmod = 0;
     46e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #0,dff066 <amiga.c.1a16882c+0xdf5173>
    custom->bltcon0 = 0x1f0;
     476:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #496,dff040 <amiga.c.1a16882c+0xdf514d>
    custom->bltcon1 = 0;
     47e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #0,dff042 <amiga.c.1a16882c+0xdf514f>
    custom->bltdpt = cleartarget;
     486:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.l a3,dff054 <amiga.c.1a16882c+0xdf5161>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     48c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #16404,dff058 <amiga.c.1a16882c+0xdf5165>
        eff1_clearstarted = TRUE;
     494:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w #1,2928 <eff1_clearstarted>
    return currentpixel += 2;
     49c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  '-> addq.l #4,52(sp)
            while (cursor[2] != EFF1_SHAPE_END)
     4a0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      movea.l 52(sp),a4
     4a4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      move.w 4(a4),d3
     4a8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      cmpi.w #321,d3
     4ac:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      '----- bne.w 36e <main+0x310>
     4b0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             movea.l a4,a0
    cursor += 3;
     4b2:	|  |  |  |  |  |  |  |                                      |  >--|--|--|--|--|--|--|--|-------------------------------------------> addq.l #6,a0
    while (currentshape[0] != EFF1_END)
     4b4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             movea.l 52(sp),a4
     4b8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             move.w 6(a4),d0
     4bc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             cmpi.w #323,d0
     4c0:	|  |  |  |  |  |  |  +--------------------------------------|--|--|--|--|--|--|--|--|--|-------------------------------------------- bne.w 34c <main+0x2ee>
    if( !eff1_clearstarted)
     4c4:	|  |  |  |  |  |  >--|--------------------------------------|--|--|--|--|--|--|--|--|--|-------------------------------------------> move.w 2928 <eff1_clearstarted>,d0
     4ca:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         ,-- bne.s 52c <main+0x4ce>
        WaitBlit();
     4cc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   movea.l 293c <GfxBase>,a6
     4d2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   jsr -228(a6)
    eff1_clearRegion( (UWORD *) eff1_linedrawbuffer[1]);
     4d6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.l 2924 <eff1_linedrawbuffer+0x4>,d2
    WaitBlit();
     4dc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   movea.l 293c <GfxBase>,a6
     4e2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   jsr -228(a6)
    custom->bltadat = 0x0000;
     4e6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #0,dff074 <amiga.c.1a16882c+0xdf5181>
    custom->bltafwm = 0xffff;
     4ee:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #-1,dff044 <amiga.c.1a16882c+0xdf5151>
    custom->bltalwm = 0xffff;
     4f6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #-1,dff046 <amiga.c.1a16882c+0xdf5153>
    custom->bltdmod = 0;
     4fe:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #0,dff066 <amiga.c.1a16882c+0xdf5173>
    custom->bltcon0 = 0x1f0;
     506:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #496,dff040 <amiga.c.1a16882c+0xdf514d>
    custom->bltcon1 = 0;
     50e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #0,dff042 <amiga.c.1a16882c+0xdf514f>
    custom->bltdpt = cleartarget;
     516:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.l d2,dff054 <amiga.c.1a16882c+0xdf5161>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     51c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #16404,dff058 <amiga.c.1a16882c+0xdf5165>
        eff1_clearstarted = TRUE;
     524:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         |   move.w #1,2928 <eff1_clearstarted>
    WaitBlit();
     52c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                         '-> movea.l 293c <GfxBase>,a6
     532:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             jsr -228(a6)
    custom->bltadat = 0x8000;
     536:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             move.w #-32768,dff074 <amiga.c.1a16882c+0xdf5181>
    custom->bltafwm = 0xffff;
     53e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             move.w #-1,dff044 <amiga.c.1a16882c+0xdf5151>
    custom->bltalwm = 0xffff;
     546:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             move.w #-1,dff046 <amiga.c.1a16882c+0xdf5153>
    custom->bltcmod = 40;
     54e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             move.w #40,dff060 <amiga.c.1a16882c+0xdf516d>
    custom->bltdmod = 40;
     556:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             move.w #40,dff066 <amiga.c.1a16882c+0xdf5173>
    for(int i=0; i<eff1_lineCount;i++)
     55e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             tst.w 2916 <eff1_lineCount>
     564:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      ,----- beq.s 5c8 <main+0x56a>
     566:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      lea 207e <eff1_lineBlits>,a2
     56c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |      moveq #0,d2
    WaitBlit();
     56e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  ,-> movea.l 293c <GfxBase>,a6
     574:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   jsr -228(a6)
    custom->bltcon0 = currentLine->bltcon0;
     578:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w (a2),dff040 <amiga.c.1a16882c+0xdf514d>
    custom->bltcon1 = currentLine->bltcon1;
     57e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w 2(a2),dff042 <amiga.c.1a16882c+0xdf514f>
    custom->bltapt = (void *)currentLine->bltapt;
     586:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.l 4(a2),dff050 <amiga.c.1a16882c+0xdf515d>
    custom->bltbmod = currentLine->bltbmod;
     58e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w 10(a2),dff062 <amiga.c.1a16882c+0xdf516f>
    custom->bltamod = currentLine->bltamod;
     596:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w 8(a2),dff064 <amiga.c.1a16882c+0xdf5171>
    custom->bltcpt = currentLine->bltcpt;
     59e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.l 12(a2),dff048 <amiga.c.1a16882c+0xdf5155>
    custom->bltdpt = currentLine->bltdpt;
     5a6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.l 16(a2),dff054 <amiga.c.1a16882c+0xdf5161>
    custom->bltsize = currentLine->bltsize;
     5ae:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w 20(a2),dff058 <amiga.c.1a16882c+0xdf5165>
    for(int i=0; i<eff1_lineCount;i++)
     5b6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   addq.l #1,d2
     5b8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   lea 22(a2),a2
     5bc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   moveq #0,d0
     5be:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   move.w 2916 <eff1_lineCount>,d0
     5c4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  |   cmp.l d2,d0
     5c6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      |  '-- bgt.s 56e <main+0x510>
}

void eff1_checkScreen()
{
    if (!sup_checkMemory(eff1_screenBuffer))
     5c8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                      '----> movea.l 291c <eff1_screenBuffer>,a0

BOOL sup_checkMemory( APTR memptr)  {
    memptr -= 8;
    ULONG *memory = memptr;

    if(*memory != 0xDEADBEEF) {
     5ce:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                             cmpi.l #-559038737,-8(a0)
     5d6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                ,----------- beq.w 7f0 <main+0x792>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     5da:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                |            pea 19f8 <PutChar+0x1c4>
     5e0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                |            jsr 13ec <KPrintF>
     5e6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                                |            addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_dumpyard))
     5e8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                    ,-----------|----------> movea.l 2918 <eff1_dumpyard>,a0
     5ee:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                    |           |            cmpi.l #-559038737,-8(a0)
     5f6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                    |        ,--|----------- beq.w 814 <main+0x7b6>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     5fa:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                    |        |  |            pea 19f8 <PutChar+0x1c4>
     600:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                    |        |  |            jsr 13ec <KPrintF>
     606:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                    |        |  |            addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_linedrawbuffer[0]))
     608:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                 ,--|--------|--|----------> lea 2920 <eff1_linedrawbuffer>,a5
     60e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                 |  |        |  |            movea.l (a5),a0
     610:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                 |  |        |  |            cmpi.l #-559038737,-8(a0)
     618:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                 |  |     ,--|--|----------- beq.w 838 <main+0x7da>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     61c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                 |  |     |  |  |            pea 19f8 <PutChar+0x1c4>
     622:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                 |  |     |  |  |            jsr 13ec <KPrintF>
     628:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |                 |  |     |  |  |            addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_linedrawbuffer[1]))
     62a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |              ,--|--|-----|--|--|----------> movea.l 2924 <eff1_linedrawbuffer+0x4>,a0
     630:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |              |  |  |     |  |  |            cmpi.l #-559038737,-8(a0)
     638:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |              |  |  |  ,--|--|--|----------- beq.w 85c <main+0x7fe>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     63c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |              |  |  |  |  |  |  |            pea 19f8 <PutChar+0x1c4>
     642:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |              |  |  |  |  |  |  |            jsr 13ec <KPrintF>
    eff1_linedrawbuffer[0] = (ULONG *)eff1_linedrawbuffer[1];
     648:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |              |  |  |  |  |  |  |            movea.l 2924 <eff1_linedrawbuffer+0x4>,a0
    }
}
     64e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |              |  |  |  |  |  |  |            addq.l #4,sp
    ULONG tmp = (ULONG)eff1_linedrawbuffer[0];
     650:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           ,--|--|--|--|--|--|--|----------> move.l 2920 <eff1_linedrawbuffer>,2924 <eff1_linedrawbuffer+0x4>
    eff1_linedrawbuffer[0] = (ULONG *)eff1_linedrawbuffer[1];
     65a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            move.l a0,2920 <eff1_linedrawbuffer>
    UWORD highword = (ULONG)eff1_screenBuffer >> 16;
     660:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            move.l 291c <eff1_screenBuffer>,d0
     666:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            move.l d0,d1
     668:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            clr.w d1
     66a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            swap d1
     66c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            move.w d1,2044 <eff1_copperList+0x6>
    UWORD lowword = (ULONG)eff1_screenBuffer & 0xffff;
     672:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            move.w d0,2048 <eff1_copperList+0xa>
    custom->cop1lc = (ULONG)eff1_copperList;
     678:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            move.l #8254,dff080 <amiga.c.1a16882c+0xdf518d>
    if( eff1_MakeBigger && eff1_ZoomFactor < 512)
     682:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            move.w 203a <eff1_ZoomFactor>,d0
     688:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |            tst.w 203c <eff1_MakeBigger>
     68e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |        ,--|--|--|--|--|--|--|--|----------- beq.w 8d4 <main+0x876>
     692:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |        |  |  |  |  |  |  |  |  |            cmpi.w #511,d0
     696:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  ,-----|--|--|--|--|--|--|--|--|----------- bhi.w 8fc <main+0x89e>
        eff1_ZoomFactor += 1;
     69a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |            move.w d0,d1
     69c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |            addq.w #1,d1
     69e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |            move.w d1,203a <eff1_ZoomFactor>
        if(eff1_ZoomFactor == 512)
     6a4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |            cmpi.w #511,d0
     6a8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  ,-------- beq.w 886 <main+0x828>
    KPrintF("Effect001 loop!\n");
     6ac:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |         pea 1a31 <PutChar+0x1fd>
     6b2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |         jsr 13ec <KPrintF>
}
     6b8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |         addq.l #4,sp
    sup_waitVBL();
     6ba:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  ,--|--|--|--|--|--|--|--|--|--|-------> jsr 172e <sup_waitVBL>
    WaitBlit();
     6c0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         movea.l 293c <GfxBase>,a6
     6c6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         jsr -228(a6)
    custom->bltafwm = 0xffff;
     6ca:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #-1,dff044 <amiga.c.1a16882c+0xdf5151>
    custom->bltalwm = 0xffff;
     6d2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #-1,dff046 <amiga.c.1a16882c+0xdf5153>
    custom->bltamod = 0;
     6da:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #0,dff064 <amiga.c.1a16882c+0xdf5171>
    custom->bltdmod = 0;
     6e2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #0,dff066 <amiga.c.1a16882c+0xdf5173>
    custom->bltcon0 = 0x9f0;
     6ea:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #2544,dff040 <amiga.c.1a16882c+0xdf514d>
    custom->bltcon1 = 0xa;
     6f2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #10,dff042 <amiga.c.1a16882c+0xdf514f>
    custom->bltapt = (APTR) eff1_linedrawbuffer[0] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     6fa:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l 2920 <eff1_linedrawbuffer>,d0
     700:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         addi.l #10238,d0
     706:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l d0,dff050 <amiga.c.1a16882c+0xdf515d>
    custom->bltdpt = (APTR) eff1_screenBuffer +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     70c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l 291c <eff1_screenBuffer>,d0
     712:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         addi.l #10238,d0
     718:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l d0,dff054 <amiga.c.1a16882c+0xdf5161>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     71e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #16404,dff058 <amiga.c.1a16882c+0xdf5165>
    eff1_clearstarted = FALSE;
     726:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #0,2928 <eff1_clearstarted>
    eff1_lineCount = 0;
     72e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         clr.w 2916 <eff1_lineCount>
    while (currentshape[0] != EFF1_END)
     734:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w 2000 <eff1_data>,d0
    UWORD *currentshape = eff1_data;
     73a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         lea 2000 <eff1_data>,a0
    while (currentshape[0] != EFF1_END)
     740:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         cmpi.w #323,d0
     744:	|  |  |  |  |  |  |  +--------------------------------------|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-------- bne.w 34c <main+0x2ee>
     748:	|  |  |  |  |  |  +--|--------------------------------------|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-------- bra.w 4c4 <main+0x466>
        dmax = -dmax;
     74c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |  '--|--|--|--|--|--|--|--|--|--|--|--|--|-------> move.w d1,d4
     74e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |         sub.w d3,d4
    dmin = y1 - y0;
     750:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |         sub.w a0,d0
    if (dmax >= dmin)
     752:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |         cmp.w d0,d4
     754:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  |     '--|--|--|--|--|--|--|--|--|--|--|--|-------- bge.w 3aa <main+0x34c>
        if (x0 >= x1)
     758:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |  '--------|--|--|--|--|--|--|--|--|--|--|--|-------> cmp.w d3,d1
     75a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  ,----- bcc.w 89e <main+0x840>
     75e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |      moveq #3,d3
        eff1_swapr(dmax, dmin);
     760:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |      exg d4,d0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     762:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  ,-> move.w a0,d2
     764:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   muls.w #40,d2
     768:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.w d2,a0
     76a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w d1,d2
     76c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   lsr.w #3,d2
     76e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   add.w a0,d2
     770:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     774:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   andi.w #15,d1
  asm("ror.w %[count],%[val]"
     778:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     77a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   or.w d1,d3
    derr = dmin - dmax;
     77c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   add.w d0,d0
     77e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.w d0,a2
     780:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   suba.w d4,a2
    if (derr < 0)
     782:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   clr.w d5
     784:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   cmp.w a2,d5
     786:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  +--|-----------|--|--|--|--|--|--|--|--|--|--|--|--|--|-- ble.w 3da <main+0x37c>
        currentLine->bltcon1 |= SIGNFLAG;
     78a:	|  |  |  |  |  |  |  |                                      |  |  |  >--|--|--|-----------|--|--|--|--|--|--|--|--|--|--|--|--|--|-> ori.w #64,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     78e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.l d7,a0
     790:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   adda.l d7,a0
     792:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   lea (0,a0,d7.l),a1
     796:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   adda.l a1,a1
     798:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   adda.l a1,a1
     79a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   suba.l d7,a1
     79c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   adda.l a1,a1
     79e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   ori.w #2890,d1
     7a2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.l #8318,d7
     7a8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w d1,(0,a1,d7.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     7ac:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   lea (0,a1,d7.l),a0
     7b0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w d3,2(a0)
    currentLine->bltamod = derr - dmax;
     7b4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.w a2,a1
     7b6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   suba.w d4,a1
     7b8:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w a1,8(a0)
    currentLine->bltbmod = dmin;
     7bc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w d0,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     7c0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   lsl.w #6,d4
     7c2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   addi.w #66,d4
     7c6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w d4,20(a0)
    currentLine->bltapt = derr;
     7ca:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.w a2,a2
     7cc:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.l a2,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     7d0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.w d2,a1
     7d2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   lea (0,a1,a3.l),a2
     7d6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.l a2,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     7da:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   adda.l 2918 <eff1_dumpyard>,a1
     7e0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.l a1,16(a0)
        eff1_lineCount++;
     7e4:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   addq.w #1,d6
     7e6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w d6,2916 <eff1_lineCount>
     7ec:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |  '-----------|--|--|--|--|--|--|--|--|--|--|--|--|--|-- bra.w 438 <main+0x3da>
        return FALSE;
    }
    ULONG length = memory[1];
    memory += length/4 + 2;
     7f0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  |  |  |  |  '--|--|--|-> moveq #-4,d0
     7f2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  |  |  |  |     |  |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     7f6:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  |  |  |  |     |  |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     7fe:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  +--|--|--|-----|--|--|-- beq.w 5e8 <main+0x58a>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     802:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  |  |  |  |     |  |  |   pea 19f8 <PutChar+0x1c4>
     808:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  |  |  |  |     |  |  |   jsr 13ec <KPrintF>
     80e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  |  |  |  |     |  |  |   addq.l #4,sp
     810:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |  '--|--|--|-----|--|--|-- bra.w 5e8 <main+0x58a>
    memory += length/4 + 2;
     814:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |     |  |  '-----|--|--|-> moveq #-4,d0
     816:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |     |  |        |  |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     81a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |     |  |        |  |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     822:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  +-----|--|--------|--|--|-- beq.w 608 <main+0x5aa>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     826:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |     |  |        |  |  |   pea 19f8 <PutChar+0x1c4>
     82c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |     |  |        |  |  |   jsr 13ec <KPrintF>
     832:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  |     |  |        |  |  |   addq.l #4,sp
     834:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |  '-----|--|--------|--|--|-- bra.w 608 <main+0x5aa>
    memory += length/4 + 2;
     838:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |        |  '--------|--|--|-> moveq #-4,d0
     83a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |        |           |  |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     83e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |        |           |  |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     846:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  +--------|-----------|--|--|-- beq.w 62a <main+0x5cc>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     84a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |        |           |  |  |   pea 19f8 <PutChar+0x1c4>
     850:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |        |           |  |  |   jsr 13ec <KPrintF>
     856:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  |        |           |  |  |   addq.l #4,sp
     858:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |  '--------|-----------|--|--|-- bra.w 62a <main+0x5cc>
    memory += length/4 + 2;
     85c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |           '-----------|--|--|-> moveq #-4,d0
     85e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |                       |  |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     862:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |                       |  |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     86a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  +-----------------------|--|--|-- beq.w 650 <main+0x5f2>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     86e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |                       |  |  |   pea 19f8 <PutChar+0x1c4>
     874:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |                       |  |  |   jsr 13ec <KPrintF>
    eff1_linedrawbuffer[0] = (ULONG *)eff1_linedrawbuffer[1];
     87a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |                       |  |  |   movea.l 2924 <eff1_linedrawbuffer+0x4>,a0
}
     880:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  |                       |  |  |   addq.l #4,sp
     882:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |  '-----------------------|--|--|-- bra.w 650 <main+0x5f2>
            eff1_MakeBigger = FALSE;
     886:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |                          '--|--|-> clr.w 203c <eff1_MakeBigger>
    KPrintF("Effect001 loop!\n");
     88c:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |                             |  |   pea 1a31 <PutChar+0x1fd>
     892:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |                             |  |   jsr 13ec <KPrintF>
}
     898:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |                             |  |   addq.l #4,sp
     89a:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  +--|-----------------------------|--|-- bra.w 6ba <main+0x65c>
     89e:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |                             '--|-> moveq #11,d3
        eff1_swapr(dmax, dmin);
     8a0:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |                                |   exg d4,d0
     8a2:	|  |  |  |  |  |  |  |                                      |  |  |  |  |  |              |  |  |                                '-- bra.w 762 <main+0x704>
     8a6:	|  |  |  |  |  |  |  |                                      |  |  |  |  '--|--------------|--|--|----------------------------------> moveq #19,d3
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     8a8:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    move.w a0,d2
     8aa:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    muls.w #40,d2
     8ae:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    movea.w d2,a0
     8b0:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    move.w d1,d2
     8b2:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    lsr.w #3,d2
     8b4:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    add.w a0,d2
     8b6:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     8ba:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    andi.w #15,d1
  asm("ror.w %[count],%[val]"
     8be:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     8c0:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    or.w d1,d3
    derr = dmin - dmax;
     8c2:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    add.w d0,d0
     8c4:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    movea.w d0,a2
     8c6:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    suba.w d4,a2
    if (derr < 0)
     8c8:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    clr.w d5
     8ca:	|  |  |  |  |  |  |  |                                      |  |  |  |     |              |  |  |                                    cmp.w a2,d5
     8cc:	|  |  |  |  |  |  |  |                                      |  |  |  |     '--------------|--|--|----------------------------------- ble.w 3da <main+0x37c>
     8d0:	|  |  |  |  |  |  |  |                                      |  |  |  '--------------------|--|--|----------------------------------- bra.w 78a <main+0x72c>
    else if(eff1_ZoomFactor > 10)
     8d4:	|  |  |  |  |  |  |  |                                      |  |  |                       |  |  '----------------------------------> cmpi.w #10,d0
     8d8:	|  |  |  |  |  |  |  |                                      |  |  |                       +--|-------------------------------------- bhi.s 8fc <main+0x89e>
        eff1_MakeBigger = TRUE;
     8da:	|  |  |  |  |  |  |  |                                      |  |  |                       |  |                                       move.w #1,203c <eff1_MakeBigger>
        eff1_ZoomFactor += 1;
     8e2:	|  |  |  |  |  |  |  |                                      |  |  |                       |  |                                       addq.w #1,d0
     8e4:	|  |  |  |  |  |  |  |                                      |  |  |                       |  |                                       move.w d0,203a <eff1_ZoomFactor>
    KPrintF("Effect001 loop!\n");
     8ea:	|  |  |  |  |  |  |  |                                      |  |  |                       |  |                                       pea 1a31 <PutChar+0x1fd>
     8f0:	|  |  |  |  |  |  |  |                                      |  |  |                       |  |                                       jsr 13ec <KPrintF>
}
     8f6:	|  |  |  |  |  |  |  |                                      |  |  |                       |  |                                       addq.l #4,sp
     8f8:	|  |  |  |  |  |  |  |                                      |  |  |                       |  +-------------------------------------- bra.w 6ba <main+0x65c>
        eff1_ZoomFactor -= 1;
     8fc:	|  |  |  |  |  |  |  |                                      |  |  |                       '--|-------------------------------------> subq.w #1,d0
     8fe:	|  |  |  |  |  |  |  |                                      |  |  |                          |                                       move.w d0,203a <eff1_ZoomFactor>
    KPrintF("Effect001 loop!\n");
     904:	|  |  |  |  |  |  |  |                                      |  |  |                          |                                       pea 1a31 <PutChar+0x1fd>
     90a:	|  |  |  |  |  |  |  |                                      |  |  |                          |                                       jsr 13ec <KPrintF>
}
     910:	|  |  |  |  |  |  |  |                                      |  |  |                          |                                       addq.l #4,sp
     912:	|  |  |  |  |  |  |  |                                      |  |  |                          '-------------------------------------- bra.w 6ba <main+0x65c>
    switch( cursor[0])
     916:	|  |  |  |  |  |  |  |                                      |  |  '----------------------------------------------------------------> move.l a0,52(sp)
    cursor += 3;
     91a:	|  |  |  |  |  |  |  |                                      |  |                                                                     addq.l #6,a0
    while (currentshape[0] != EFF1_END)
     91c:	|  |  |  |  |  |  |  |                                      |  |                                                                     movea.l 52(sp),a4
     920:	|  |  |  |  |  |  |  |                                      |  |                                                                     move.w 6(a4),d0
     924:	|  |  |  |  |  |  |  |                                      |  |                                                                     cmpi.w #323,d0
     928:	|  |  |  |  |  |  |  +--------------------------------------|--|-------------------------------------------------------------------- bne.w 34c <main+0x2ee>
     92c:	|  |  |  |  |  |  +--|--------------------------------------|--|-------------------------------------------------------------------- bra.w 4c4 <main+0x466>
            cursor++;
     930:	|  |  |  |  |  |  |  |                                      '--|-------------------------------------------------------------------> addq.l #2,a0
     932:	|  |  |  |  |  |  |  |                                         |                                                                     move.l a0,52(sp)
            while (cursor[2] != EFF1_SHAPE_END)
     936:	|  |  |  |  |  |  |  |                                         |                                                                     cmpi.w #321,d3
     93a:	|  |  |  |  |  |  |  |                                         '-------------------------------------------------------------------- beq.w 4b2 <main+0x454>
    eff1_ay = cursor[1] << 8;
     93e:	|  |  |  |  |  |  |  |                                               ,-------------------------------------------------------------> movea.l 52(sp),a5
     942:	|  |  |  |  |  |  |  |                                               |                                                               moveq #0,d4
     944:	|  |  |  |  |  |  |  |                                               |                                                               move.w 2(a5),d4
     948:	|  |  |  |  |  |  |  |                                               |                                                               lsl.l #8,d4
    eff1_by = cursor[3] << 8;
     94a:	|  |  |  |  |  |  |  |                                               |                                                               moveq #0,d2
     94c:	|  |  |  |  |  |  |  |                                               |                                                               move.w 6(a5),d2
     950:	|  |  |  |  |  |  |  |                                               |                                                               lsl.l #8,d2
    eff1_cx = cursor[4] << 8;
     952:	|  |  |  |  |  |  |  |                                               |                                                               moveq #0,d5
     954:	|  |  |  |  |  |  |  |                                               |                                                               move.w 8(a5),d5
     958:	|  |  |  |  |  |  |  |                                               |                                                               lsl.l #8,d5
    eff1_cy = cursor[5] << 8;
     95a:	|  |  |  |  |  |  |  |                                               |                                                               moveq #0,d0
     95c:	|  |  |  |  |  |  |  |                                               |                                                               move.w 10(a5),d0
     960:	|  |  |  |  |  |  |  |                                               |                                                               lsl.l #8,d0
     962:	|  |  |  |  |  |  |  |                                               |                                                               movea.l d0,a3
    eff1_ax = (eff1_ax * zoomfactor) >> 8;
     964:	|  |  |  |  |  |  |  |                                               |                                                               moveq #0,d0
     966:	|  |  |  |  |  |  |  |                                               |                                                               move.w 203a <eff1_ZoomFactor>,d0
     96c:	|  |  |  |  |  |  |  |                                               |                                                               movea.l d0,a2
    eff1_ax = cursor[0] << 8;
     96e:	|  |  |  |  |  |  |  |                                               |                                                               move.w (a5),d0
     970:	|  |  |  |  |  |  |  |                                               |                                                               lsl.l #8,d0
    eff1_ax = (eff1_ax * zoomfactor) >> 8;
     972:	|  |  |  |  |  |  |  |                                               |                                                               move.l a2,-(sp)
     974:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,-(sp)
     976:	|  |  |  |  |  |  |  |                                               |                                                               jsr 1804 <__mulsi3>
     97c:	|  |  |  |  |  |  |  |                                               |                                                               addq.l #8,sp
     97e:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d7
     980:	|  |  |  |  |  |  |  |                                               |                                                               lsr.l #8,d7
     982:	|  |  |  |  |  |  |  |                                               |                                                               move.l d7,207a <eff1_ax>
    eff1_ay = (eff1_ay * zoomfactor) >> 8;
     988:	|  |  |  |  |  |  |  |                                               |                                                               move.l a2,-(sp)
     98a:	|  |  |  |  |  |  |  |                                               |                                                               move.l d4,-(sp)
     98c:	|  |  |  |  |  |  |  |                                               |                                                               jsr 1804 <__mulsi3>
     992:	|  |  |  |  |  |  |  |                                               |                                                               addq.l #8,sp
     994:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d6
     996:	|  |  |  |  |  |  |  |                                               |                                                               lsr.l #8,d6
     998:	|  |  |  |  |  |  |  |                                               |                                                               move.l d6,2076 <eff1_ay>
    eff1_bx = cursor[2] << 8;
     99e:	|  |  |  |  |  |  |  |                                               |                                                               lsl.l #8,d3
    eff1_bx = (eff1_bx * zoomfactor) >> 8;
     9a0:	|  |  |  |  |  |  |  |                                               |                                                               move.l a2,-(sp)
     9a2:	|  |  |  |  |  |  |  |                                               |                                                               andi.l #16776960,d3
     9a8:	|  |  |  |  |  |  |  |                                               |                                                               move.l d3,-(sp)
     9aa:	|  |  |  |  |  |  |  |                                               |                                                               jsr 1804 <__mulsi3>
     9b0:	|  |  |  |  |  |  |  |                                               |                                                               addq.l #8,sp
     9b2:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d4
     9b4:	|  |  |  |  |  |  |  |                                               |                                                               lsr.l #8,d4
     9b6:	|  |  |  |  |  |  |  |                                               |                                                               move.l d4,2072 <eff1_bx>
    eff1_by = (eff1_by * zoomfactor) >> 8;
     9bc:	|  |  |  |  |  |  |  |                                               |                                                               move.l a2,-(sp)
     9be:	|  |  |  |  |  |  |  |                                               |                                                               move.l d2,-(sp)
     9c0:	|  |  |  |  |  |  |  |                                               |                                                               jsr 1804 <__mulsi3>
     9c6:	|  |  |  |  |  |  |  |                                               |                                                               addq.l #8,sp
     9c8:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d2
     9ca:	|  |  |  |  |  |  |  |                                               |                                                               lsr.l #8,d2
     9cc:	|  |  |  |  |  |  |  |                                               |                                                               move.l d2,206e <eff1_by>
    eff1_cx = (eff1_cx * zoomfactor) >> 8;
     9d2:	|  |  |  |  |  |  |  |                                               |                                                               move.l a2,-(sp)
     9d4:	|  |  |  |  |  |  |  |                                               |                                                               move.l d5,-(sp)
     9d6:	|  |  |  |  |  |  |  |                                               |                                                               jsr 1804 <__mulsi3>
     9dc:	|  |  |  |  |  |  |  |                                               |                                                               addq.l #8,sp
     9de:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d5
     9e0:	|  |  |  |  |  |  |  |                                               |                                                               lsr.l #8,d5
     9e2:	|  |  |  |  |  |  |  |                                               |                                                               move.l d5,206a <eff1_cx>
    eff1_cy = (eff1_cy * zoomfactor) >> 8;
     9e8:	|  |  |  |  |  |  |  |                                               |                                                               move.l a2,-(sp)
     9ea:	|  |  |  |  |  |  |  |                                               |                                                               move.l a3,-(sp)
     9ec:	|  |  |  |  |  |  |  |                                               |                                                               jsr 1804 <__mulsi3>
     9f2:	|  |  |  |  |  |  |  |                                               |                                                               addq.l #8,sp
     9f4:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d3
     9f6:	|  |  |  |  |  |  |  |                                               |                                                               lsr.l #8,d3
     9f8:	|  |  |  |  |  |  |  |                                               |                                                               move.l d3,2066 <eff1_cy>
    LONG Ax = eff1_ax - eff1_bx - eff1_bx + eff1_cx;
     9fe:	|  |  |  |  |  |  |  |                                               |                                                               move.l d4,d1
     a00:	|  |  |  |  |  |  |  |                                               |                                                               add.l d4,d1
     a02:	|  |  |  |  |  |  |  |                                               |                                                               move.l d7,d0
     a04:	|  |  |  |  |  |  |  |                                               |                                                               sub.l d1,d0
     a06:	|  |  |  |  |  |  |  |                                               |                                                               add.l d0,d5
    LONG Bx = eff1_bx - eff1_ax;
     a08:	|  |  |  |  |  |  |  |                                               |                                                               move.l d4,d1
     a0a:	|  |  |  |  |  |  |  |                                               |                                                               sub.l d7,d1
    LONG d1x = ((Bx+Bx)>>2) + (Ax>>4);
     a0c:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #1,d1
     a0e:	|  |  |  |  |  |  |  |                                               |                                                               move.l d5,d0
     a10:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #4,d0
     a12:	|  |  |  |  |  |  |  |                                               |                                                               add.l d0,d1
    LONG d2x = (Ax+Ax)>>4;
     a14:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #3,d5
     a16:	|  |  |  |  |  |  |  |                                               |                                                               movea.l d5,a2
    LONG Ay = eff1_ay - eff1_by - eff1_by + eff1_cy;
     a18:	|  |  |  |  |  |  |  |                                               |                                                               add.l d6,d3
     a1a:	|  |  |  |  |  |  |  |                                               |                                                               move.l d3,d0
     a1c:	|  |  |  |  |  |  |  |                                               |                                                               sub.l d2,d0
     a1e:	|  |  |  |  |  |  |  |                                               |                                                               sub.l d2,d0
    LONG By = eff1_by - eff1_ay;
     a20:	|  |  |  |  |  |  |  |                                               |                                                               sub.l d6,d2
    LONG d1y = ((By+By)>>2) + (Ay>>4);
     a22:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #1,d2
     a24:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d3
     a26:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #4,d3
     a28:	|  |  |  |  |  |  |  |                                               |                                                               add.l d3,d2
    LONG d2y = (Ay+Ay)>>4;
     a2a:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #3,d0
     a2c:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,64(sp)
    for(int i=0;i<4;i++)
     a30:	|  |  |  |  |  |  |  |                                               |                                                               movea.w 2916 <eff1_lineCount>,a1
        if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     a36:	|  |  |  |  |  |  |  |                                               |                                                               move.l 2924 <eff1_linedrawbuffer+0x4>,d5
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     a3c:	|  |  |  |  |  |  |  |                                               |                                                               movea.l 2918 <eff1_dumpyard>,a3
        targetxexpanded += d1x;
     a42:	|  |  |  |  |  |  |  |                                               |                                                               move.l d1,d4
     a44:	|  |  |  |  |  |  |  |                                               |                                                               add.l d7,d4
     a46:	|  |  |  |  |  |  |  |                                               |                                                               move.l d4,48(sp)
        d1x += d2x;
     a4a:	|  |  |  |  |  |  |  |                                               |                                                               add.l a2,d1
     a4c:	|  |  |  |  |  |  |  |                                               |                                                               move.l d1,60(sp)
        targetyexpanded += d1y;
     a50:	|  |  |  |  |  |  |  |                                               |                                                               move.l d2,d0
     a52:	|  |  |  |  |  |  |  |                                               |                                                               add.l d6,d0
     a54:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,56(sp)
        d1y += d2y;
     a58:	|  |  |  |  |  |  |  |                                               |                                                               add.l 64(sp),d2
     a5c:	|  |  |  |  |  |  |  |                                               |                                                               move.l d2,68(sp)
        UWORD starty = startyexpanded >> 8;
     a60:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #8,d6
     a62:	|  |  |  |  |  |  |  |                                               |                                                               movea.l d6,a0
     a64:	|  |  |  |  |  |  |  |                                               |                                                               move.w d6,d2
        UWORD targety = targetyexpanded >> 8;
     a66:	|  |  |  |  |  |  |  |                                               |                                                               move.l d0,d6
     a68:	|  |  |  |  |  |  |  |                                               |                                                               asr.l #8,d6
     a6a:	|  |  |  |  |  |  |  |                                               |                                                               move.w d6,d3
    if (y0 == y1)
     a6c:	|  |  |  |  |  |  |  |                                               |                                                               cmp.w d6,d2
     a6e:	|  |  |  |  |  |  |  |                                               |              ,----------------------------------------------- beq.w b18 <main+0xaba>
        if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     a72:	|  |  |  |  |  |  |  |                                               |              |                                                moveq #0,d1
     a74:	|  |  |  |  |  |  |  |                                               |              |                                                move.w a1,d1
     a76:	|  |  |  |  |  |  |  |                                               |              |                                                movea.l d1,a5
        UWORD startx = startxexpanded >> 8;
     a78:	|  |  |  |  |  |  |  |                                               |              |                                                move.l d7,d0
     a7a:	|  |  |  |  |  |  |  |                                               |              |                                                asr.l #8,d0
     a7c:	|  |  |  |  |  |  |  |                                               |              |                                                move.w d0,d1
        UWORD targetx = targetxexpanded >> 8;
     a7e:	|  |  |  |  |  |  |  |                                               |              |                                                asr.l #8,d4
     a80:	|  |  |  |  |  |  |  |                                               |              |                                                move.w d4,d7
    if (y0 > y1)
     a82:	|  |  |  |  |  |  |  |                                               |              |                                                cmp.w d6,d2
     a84:	|  |  |  |  |  |  |  |                 ,-----------------------------|--------------|----------------------------------------------- bhi.w 10bc <main+0x105e>
     a88:	|  |  |  |  |  |  |  |                 |                             |              |                                                movea.w d6,a0
    dmax = x1 - x0;
     a8a:	|  |  |  |  |  |  |  |                 |                             |              |                                                move.w d7,d0
     a8c:	|  |  |  |  |  |  |  |                 |                             |              |                                                sub.w d1,d0
    if (dmax < 0)
     a8e:	|  |  |  |  |  |  |  |  ,--------------|-----------------------------|--------------|----------------------------------------------- bmi.w e30 <main+0xdd2>
    dmin = y1 - y0;
     a92:	|  |  |  |  |  |  |  |  |        ,-----|-----------------------------|--------------|----------------------------------------------> suba.w d2,a0
     a94:	|  |  |  |  |  |  |  |  |        |     |                             |              |                                                movea.w a0,a4
    if (dmax >= dmin)
     a96:	|  |  |  |  |  |  |  |  |        |     |                             |              |                                                cmp.w a0,d0
     a98:	|  |  |  |  |  |  |  |  |        |     |                             |              |                       ,----------------------- blt.w e3e <main+0xde0>
        if (x0 >= x1)
     a9c:	|  |  |  |  |  |  |  |  |        |     |                             |              |                       |  ,-------------------> cmp.w d7,d1
     a9e:	|  |  |  |  |  |  |  |  |     ,--|-----|-----------------------------|--------------|-----------------------|--|-------------------- bcs.w 10e2 <main+0x1084>
     aa2:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     moveq #23,d7
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     aa4:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     move.w d1,d4
     aa6:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     lsr.w #3,d4
     aa8:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     muls.w #40,d2
     aac:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     add.w d4,d2
     aae:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     ab2:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     andi.w #15,d1
  asm("ror.w %[count],%[val]"
     ab6:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     ab8:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     or.w d1,d7
    derr = dmin - dmax;
     aba:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     adda.w a4,a4
     abc:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     movea.w a4,a6
     abe:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     suba.w d0,a6
    if (derr < 0)
     ac0:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     clr.w d4
     ac2:	|  |  |  |  |  |  |  |  |     |  |     |                             |              |                       |  |                     cmp.w a6,d4
     ac4:	|  |  |  |  |  |  |  |  |  ,--|--|-----|-----------------------------|--------------|-----------------------|--|-------------------- bgt.w e6e <main+0xe10>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     ac8:	|  |  |  |  |  |  |  |  |  |  |  |  ,--|-----------------------------|--------------|-----------------------|--|-------------------> lea (0,a5,a5.l),a0
     acc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     adda.l a5,a0
     ace:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     adda.l a0,a0
     ad0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     adda.l a0,a0
     ad2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     suba.l a5,a0
     ad4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     adda.l a0,a0
     ad6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     ori.w #2890,d1
     ada:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     lea 207e <eff1_lineBlits>,a5
     ae0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     ae4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     adda.l a5,a0
     ae6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.w d7,2(a0)
    currentLine->bltamod = derr - dmax;
     aea:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.w a6,d1
     aec:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     sub.w d0,d1
     aee:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     af2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     af6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     lsl.w #6,d0
     af8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     addi.w #66,d0
     afc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.w d0,20(a0)
    currentLine->bltapt = derr;
     b00:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     movea.w a6,a6
     b02:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     b06:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     movea.w d2,a4
     b08:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     lea (0,a4,d5.l),a5
     b0c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     b10:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     adda.l a3,a4
     b12:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l a4,16(a0)
            eff1_lineCount++;
     b16:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     addq.w #1,a1
        targetxexpanded += d1x;
     b18:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              >-----------------------|--|-------------------> move.l 60(sp),d0
     b1c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     add.l 48(sp),d0
     b20:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l d0,44(sp)
        d1x += d2x;
     b24:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l 60(sp),d1
     b28:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     add.l a2,d1
     b2a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l d1,60(sp)
        targetyexpanded += d1y;
     b2e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l 68(sp),d2
     b32:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     add.l 56(sp),d2
     b36:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l d2,56(sp)
        d1y += d2y;
     b3a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l 64(sp),d4
     b3e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     add.l 68(sp),d4
     b42:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.l d4,68(sp)
        UWORD targety = targetyexpanded >> 8;
     b46:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     asr.l #8,d2
     b48:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     movea.l d2,a4
     b4a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     move.w d2,d7
    if (y0 == y1)
     b4c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |                       |  |                     cmp.w d3,d2
     b4e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        ,--------------|--|-------------------- beq.w bfc <main+0xb9e>
     b52:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     move.l d0,d2
        if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     b54:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     moveq #0,d0
     b56:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     move.w a1,d0
     b58:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     movea.l d0,a5
        UWORD startx = startxexpanded >> 8;
     b5a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     move.l 48(sp),d0
     b5e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     asr.l #8,d0
     b60:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     move.w d0,d1
        UWORD targetx = targetxexpanded >> 8;
     b62:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     asr.l #8,d2
     b64:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     move.w d2,d4
    if (y0 > y1)
     b66:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                             |              |        |              |  |                     cmp.w d3,d7
     b68:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                 ,-----------|--------------|--------|--------------|--|-------------------- bcs.w 10a0 <main+0x1042>
     b6c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                 |           |              |        |              |  |                     movea.w a4,a0
    dmax = x1 - x0;
     b6e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                 |           |              |        |              |  |                     move.w d4,d0
     b70:	|  |  |  |  |  |  |  |  |  |  |  |  |  |                 |           |              |        |              |  |                     sub.w d1,d0
    if (dmax < 0)
     b72:	|  |  |  |  |  |  |  |  |  |  |  |  |  |           ,-----|-----------|--------------|--------|--------------|--|-------------------- bmi.w ec6 <main+0xe68>
    dmin = y1 - y0;
     b76:	|  |  |  |  |  |  |  |  |  |  |  |  |  |           |  ,--|-----------|--------------|--------|--------------|--|-------------------> suba.w d3,a0
     b78:	|  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |           |              |        |              |  |                     move.w a0,d6
    if (dmax >= dmin)
     b7a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |           |              |        |              |  |                     cmp.w a0,d0
     b7c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |           |              |        |              |  |  ,----------------- blt.w ed4 <main+0xe76>
        if (x0 >= x1)
     b80:	|  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |           |              |        |              |  |  |  ,-------------> cmp.w d4,d1
     b82:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     ,-----|--|--|-----------|--------------|--------|--------------|--|--|--|-------------- bcs.w 1116 <main+0x10b8>
     b86:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               moveq #23,d4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     b88:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               move.w d1,d2
     b8a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               lsr.w #3,d2
     b8c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               muls.w #40,d3
     b90:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               add.w d2,d3
     b92:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     b96:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               andi.w #15,d1
  asm("ror.w %[count],%[val]"
     b9a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     b9c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               or.w d1,d4
    derr = dmin - dmax;
     b9e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               add.w d6,d6
     ba0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               movea.w d6,a6
     ba2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               suba.w d0,a6
    if (derr < 0)
     ba4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               clr.w d2
     ba6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |           |              |        |              |  |  |  |               cmp.w a6,d2
     ba8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|-----|--|--|-----------|--------------|--------|--------------|--|--|--|-------------- bgt.w f04 <main+0xea6>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     bac:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|--|--|-----------|--------------|--------|--------------|--|--|--|-------------> lea (0,a5,a5.l),a0
     bb0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               adda.l a5,a0
     bb2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               adda.l a0,a0
     bb4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               adda.l a0,a0
     bb6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               suba.l a5,a0
     bb8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               adda.l a0,a0
     bba:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               ori.w #2890,d1
     bbe:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               lea 207e <eff1_lineBlits>,a5
     bc4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     bc8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               adda.l a5,a0
     bca:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.w d4,2(a0)
    currentLine->bltamod = derr - dmax;
     bce:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.w a6,d1
     bd0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               sub.w d0,d1
     bd2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     bd6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.w d6,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     bda:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               lsl.w #6,d0
     bdc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               addi.w #66,d0
     be0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.w d0,20(a0)
    currentLine->bltapt = derr;
     be4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               movea.w a6,a6
     be6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     bea:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               movea.w d3,a5
     bec:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               lea (0,a5,d5.l),a6
     bf0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l a6,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     bf4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               adda.l a3,a5
     bf6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l a5,16(a0)
            eff1_lineCount++;
     bfa:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               addq.w #1,a1
        targetxexpanded += d1x;
     bfc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        >--------------|--|--|--|-------------> move.l 60(sp),d4
     c00:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               add.l 44(sp),d4
        targetyexpanded += d1y;
     c04:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l 68(sp),d0
     c08:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               add.l 56(sp),d0
     c0c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l d0,56(sp)
        d1y += d2y;
     c10:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l 64(sp),d1
     c14:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               add.l 68(sp),d1
     c18:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l d1,64(sp)
        UWORD targety = targetyexpanded >> 8;
     c1c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.l d0,d6
     c1e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               asr.l #8,d6
     c20:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               move.w d6,d3
    if (y0 == y1)
     c22:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |              |  |  |  |               cmp.w d6,d7
     c24:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  ,-----------|--|--|--|-------------- beq.w cdc <main+0xc7e>
        if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     c28:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               moveq #0,d2
     c2a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               move.w a1,d2
     c2c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               movea.l d2,a5
        UWORD startx = startxexpanded >> 8;
     c2e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               move.l 44(sp),d0
     c32:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               asr.l #8,d0
     c34:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               move.w d0,d2
        UWORD targetx = targetxexpanded >> 8;
     c36:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               move.l d4,d1
     c38:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               asr.l #8,d1
     c3a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               movea.w d1,a0
    if (y0 > y1)
     c3c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |        |  |           |  |  |  |               cmp.w d6,d7
     c3e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |     ,--|--|-----------|--|--|--|-------------- bhi.w 108a <main+0x102c>
     c42:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |     |  |  |           |  |  |  |               move.w d6,d0
    dmax = x1 - x0;
     c44:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |     |  |  |           |  |  |  |               move.w a0,d1
     c46:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |              |     |  |  |           |  |  |  |               sub.w d2,d1
    if (dmax < 0)
     c48:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |           ,--|-----|--|--|-----------|--|--|--|-------------- bmi.w f5c <main+0xefe>
    dmin = y1 - y0;
     c4c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |           |  |  ,--|--|--|-----------|--|--|--|-------------> sub.w d7,d0
     c4e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |           |  |  |  |  |  |           |  |  |  |               movea.w d0,a4
    if (dmax >= dmin)
     c50:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |           |  |  |  |  |  |           |  |  |  |               cmp.w d0,d1
     c52:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |           |  |  |  |  |  |           |  |  |  |  ,----------- blt.w f6a <main+0xf0c>
        if (x0 >= x1)
     c56:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |           |  |  |  |  |  |           |  |  |  |  |  ,-------> cmp.w a0,d2
     c58:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     ,-----|-----------|--|--|--|--|--|-----------|--|--|--|--|--|-------- bcs.w 114c <main+0x10ee>
     c5c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         movea.w #23,a0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     c60:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         move.w d2,d0
     c62:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         lsr.w #3,d0
     c64:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         muls.w #40,d7
     c68:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         add.w d0,d7
     c6a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         andi.w #-2,d7
     c6e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         move.w d7,68(sp)
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     c72:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         andi.w #15,d2
  asm("ror.w %[count],%[val]"
     c76:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     c78:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         move.w a0,d0
     c7a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         or.w d2,d0
    derr = dmin - dmax;
     c7c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         adda.w a4,a4
     c7e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         movea.w a4,a6
     c80:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         suba.w d1,a6
    if (derr < 0)
     c82:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         clr.w d7
     c84:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |           |  |  |  |  |  |           |  |  |  |  |  |         cmp.w a6,d7
     c86:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|-----|-----------|--|--|--|--|--|-----------|--|--|--|--|--|-------- bgt.w fa2 <main+0xf44>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     c8a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|-----------|--|--|--|--|--|-----------|--|--|--|--|--|-------> lea (0,a5,a5.l),a0
     c8e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         adda.l a5,a0
     c90:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         adda.l a0,a0
     c92:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         adda.l a0,a0
     c94:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         suba.l a5,a0
     c96:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         adda.l a0,a0
     c98:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         ori.w #2890,d2
     c9c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         lea 207e <eff1_lineBlits>,a5
     ca2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.w d2,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     ca6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         adda.l a5,a0
     ca8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.w d0,2(a0)
    currentLine->bltamod = derr - dmax;
     cac:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.w a6,d0
     cae:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         sub.w d1,d0
     cb0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.w d0,8(a0)
    currentLine->bltbmod = dmin;
     cb4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     cb8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         lsl.w #6,d1
     cba:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         addi.w #66,d1
     cbe:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.w d1,20(a0)
    currentLine->bltapt = derr;
     cc2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         movea.w a6,a6
     cc4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     cc8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         movea.w 68(sp),a4
     ccc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         lea (0,a4,d5.l),a5
     cd0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     cd4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         adda.l a3,a4
     cd6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.l a4,16(a0)
            eff1_lineCount++;
     cda:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         addq.w #1,a1
        targetyexpanded += d1y;
     cdc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  >-----------|--|--|--|--|--|-------> move.l 64(sp),d7
     ce0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         add.l 56(sp),d7
        UWORD targety = targetyexpanded >> 8;
     ce4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         asr.l #8,d7
     ce6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         move.w d7,d0
    if (y0 == y1)
     ce8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |           |  |  |  |  |  |         cmp.w d7,d3
     cea:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  ,--------|--|--|--|--|--|-------- beq.w d9a <main+0xd3c>
        if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     cee:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         moveq #0,d1
     cf0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         move.w a1,d1
        UWORD startx = startxexpanded >> 8;
     cf2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         move.l d4,d2
     cf4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         asr.l #8,d2
        d1x += d2x;
     cf6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         adda.l 60(sp),a2
        targetxexpanded += d1x;
     cfa:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         add.l a2,d4
        UWORD targetx = targetxexpanded >> 8;
     cfc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         asr.l #8,d4
     cfe:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         movea.w d4,a2
    if (y0 > y1)
     d00:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         cmp.w d7,d3
     d02:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     ,-- bls.s d12 <main+0xcb4>
        eff1_swapr(x0, x1);
     d04:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     |   move.w d2,d0
     d06:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     |   exg d0,d4
     d08:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     |   move.w d0,d2
     d0a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     |   movea.w d4,a2
        eff1_swapr(y0, y1);
     d0c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     |   exg d6,d7
     d0e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     |   move.w d6,d3
     d10:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     |   move.w d7,d0
    dmax = x1 - x0;
     d12:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |     '-> move.w a2,d4
     d14:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |        |  |  |  |  |  |         sub.w d2,d4
    if (dmax < 0)
     d16:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |     ,--|--|--|--|--|--|-------- bmi.w ffc <main+0xf9e>
    dmin = y1 - y0;
     d1a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |     |  |  |  |  |  |  |         sub.w d3,d0
    if (dmax >= dmin)
     d1c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |     |  |  |  |  |  |  |         cmp.w d0,d4
     d1e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  ,--|--|--|--|--|--|--|-------- blt.w 1008 <main+0xfaa>
        if (x0 >= x1)
     d22:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,----> cmp.w a2,d2
     d24:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     ,-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bcs.w 1186 <main+0x1128>
     d28:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      moveq #23,d6
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     d2a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d3
     d2e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d2,d7
     d30:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d7
     d32:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.w d7,d3
     d34:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     d38:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d2
  asm("ror.w %[count],%[val]"
     d3c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     d3e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      or.w d2,d6
    derr = dmin - dmax;
     d40:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d0,a0
     d42:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.w d0,a0
     d44:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a0,d7
     d46:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.w d4,d7
    if (derr < 0)
     d48:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bmi.w 1034 <main+0xfd6>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     d4c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----> move.l d1,d0
     d4e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d1,d0
     d50:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d1,d0
     d52:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d0,d0
     d54:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d0,d0
     d56:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.l d1,d0
     d58:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d0,d0
     d5a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d2
     d5e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea 207e <eff1_lineBlits>,a2
     d64:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d2,(0,a2,d0.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     d68:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d6,(2,a2,d0.l)
    currentLine->bltamod = derr - dmax;
     d6c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d7,a4
     d6e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.w d4,a4
     d70:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a4,(8,a2,d0.l)
    currentLine->bltbmod = dmin;
     d74:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a0,(10,a2,d0.l)
    currentLine->bltsize = (dmax << 6) + 66;
     d78:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d4
     d7a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d4
     d7e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d4,(20,a2,d0.l)
    currentLine->bltapt = derr;
     d82:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d7,a5
     d84:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a5,(4,a2,d0.l)
    currentLine->bltcpt = (APTR) dst + offset;
     d88:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d3,a0
     d8a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a0,d5.l),a6
     d8e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,(12,a2,d0.l)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     d92:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a3
     d94:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a3,(16,a2,d0.l)
            eff1_lineCount++;
     d98:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
    for(int i=0;i<4;i++)
     d9a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  >--|--|--|--|--|--|--|--|--|----> move.w a1,2916 <eff1_lineCount>
    if( !eff1_clearstarted && !CHECK_BIT(custom->dmaconr, 14))
     da0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w 2928 <eff1_clearstarted>,d0
     da6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,-- bne.s e04 <main+0xda6>
     da8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w dff002 <amiga.c.1a16882c+0xdf510f>,d0
     dae:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   btst #14,d0
     db2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  +-- bne.s e04 <main+0xda6>
    WaitBlit();
     db4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.l 293c <GfxBase>,a6
     dba:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   jsr -228(a6)
    custom->bltadat = 0x0000;
     dbe:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #0,dff074 <amiga.c.1a16882c+0xdf5181>
    custom->bltafwm = 0xffff;
     dc6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #-1,dff044 <amiga.c.1a16882c+0xdf5151>
    custom->bltalwm = 0xffff;
     dce:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #-1,dff046 <amiga.c.1a16882c+0xdf5153>
    custom->bltdmod = 0;
     dd6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #0,dff066 <amiga.c.1a16882c+0xdf5173>
    custom->bltcon0 = 0x1f0;
     dde:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #496,dff040 <amiga.c.1a16882c+0xdf514d>
    custom->bltcon1 = 0;
     de6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #0,dff042 <amiga.c.1a16882c+0xdf514f>
    custom->bltdpt = cleartarget;
     dee:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.l d5,dff054 <amiga.c.1a16882c+0xdf5161>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     df4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #16404,dff058 <amiga.c.1a16882c+0xdf5165>
        eff1_clearstarted = TRUE;
     dfc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #1,2928 <eff1_clearstarted>
    cursor += 4;
     e04:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  '-> addq.l #8,52(sp)
            while (cursor[2] != EFF1_SHAPE_END)
     e08:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.l 52(sp),a2
     e0c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w 4(a2),d3
     e10:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      cmpi.w #321,d3
     e14:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  '--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bne.w 93e <main+0x8e0>
     e18:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.l a2,a0
    cursor += 3;
     e1a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      addq.l #6,a0
    while (currentshape[0] != EFF1_END)
     e1c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.l 52(sp),a4
     e20:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w 6(a4),d0
     e24:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      cmpi.w #323,d0
     e28:	|  |  |  |  |  |  |  '--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bne.w 34c <main+0x2ee>
     e2c:	|  |  |  |  |  |  '-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bra.w 4c4 <main+0x466>
        dmax = -dmax;
     e30:	|  |  |  |  |  |        >--|--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----> move.w d1,d0
     e32:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.w d7,d0
    dmin = y1 - y0;
     e34:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.w d2,a0
     e36:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w a0,a4
    if (dmax >= dmin)
     e38:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a0,d0
     e3a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  '--|--|--|--|--|----- bge.w a9c <main+0xa3e>
        if (x0 >= x1)
     e3e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  '-----|--|--|--|--|----> cmp.w d7,d1
     e40:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  ,-----|--|--|--|--|----- bcc.w 10d8 <main+0x107a>
     e44:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |      moveq #3,d7
        eff1_swapr(dmax, dmin);
     e46:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |      exg d0,a0
     e48:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |      movea.w a0,a4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     e4a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|--|--|--|--|----> move.w d1,d4
     e4c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d4
     e4e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d2
     e52:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.w d4,d2
     e54:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     e58:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d1
  asm("ror.w %[count],%[val]"
     e5c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     e5e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      or.w d1,d7
    derr = dmin - dmax;
     e60:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.w a4,a4
     e62:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w a4,a6
     e64:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.w d0,a6
    if (derr < 0)
     e66:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      clr.w d4
     e68:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a6,d4
     e6a:	|  |  |  |  |  |        |  |  |  |  +--|--|--|--|--|--|--|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- ble.w ac8 <main+0xa6a>
        currentLine->bltcon1 |= SIGNFLAG;
     e6e:	|  |  |  |  |  |        |  >--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----> ori.w #64,d7
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     e72:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,a5.l),a0
     e76:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     e78:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     e7a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     e7c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.l a5,a0
     e7e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     e80:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d1
     e84:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea 207e <eff1_lineBlits>,a5
     e8a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     e8e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     e90:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d7,2(a0)
    currentLine->bltamod = derr - dmax;
     e94:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a6,d1
     e96:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.w d0,d1
     e98:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     e9c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     ea0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d0
     ea2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d0
     ea6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d0,20(a0)
    currentLine->bltapt = derr;
     eaa:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w a6,a6
     eac:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     eb0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d2,a4
     eb2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a4,d5.l),a5
     eb6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     eba:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a3,a4
     ebc:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a4,16(a0)
            eff1_lineCount++;
     ec0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
     ec2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  '--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bra.w b18 <main+0xaba>
        dmax = -dmax;
     ec6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  >--|--|--|--|--|-----|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|----> move.w d1,d0
     ec8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.w d4,d0
    dmin = y1 - y0;
     eca:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.w d3,a0
     ecc:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a0,d6
    if (dmax >= dmin)
     ece:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a0,d0
     ed0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  '--|--|--|----- bge.w b80 <main+0xb22>
        if (x0 >= x1)
     ed4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  '-----|--|--|----> cmp.w d4,d1
     ed6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  ,-----|--|--|----- bcc.w 110c <main+0x10ae>
     eda:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |     |  |  |      moveq #3,d4
        eff1_swapr(dmax, dmin);
     edc:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |     |  |  |      exg d0,a0
     ede:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |     |  |  |      move.w a0,d6
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     ee0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  ,--|--|--|----> move.w d1,d2
     ee2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d2
     ee4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d3
     ee8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.w d2,d3
     eea:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     eee:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d1
  asm("ror.w %[count],%[val]"
     ef2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     ef4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      or.w d1,d4
    derr = dmin - dmax;
     ef6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.w d6,d6
     ef8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d6,a6
     efa:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.w d0,a6
    if (derr < 0)
     efc:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      clr.w d2
     efe:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a6,d2
     f00:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  +--|--|--|--|--|--|-----|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|----- ble.w bac <main+0xb4e>
        currentLine->bltcon1 |= SIGNFLAG;
     f04:	|  |  |  |  |  |        |  |  |  |  |  |  >--|--|--|--|--|--|--|--|-----|--|--|--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|----> ori.w #64,d4
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     f08:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,a5.l),a0
     f0c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     f0e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     f10:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     f12:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.l a5,a0
     f14:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     f16:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d1
     f1a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea 207e <eff1_lineBlits>,a5
     f20:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     f24:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     f26:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d4,2(a0)
    currentLine->bltamod = derr - dmax;
     f2a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a6,d1
     f2c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.w d0,d1
     f2e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     f32:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d6,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     f36:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d0
     f38:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d0
     f3c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d0,20(a0)
    currentLine->bltapt = derr;
     f40:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w a6,a6
     f42:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     f46:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d3,a5
     f48:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,d5.l),a6
     f4c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     f50:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a3,a5
     f52:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a5,16(a0)
            eff1_lineCount++;
     f56:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
     f58:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |  '--|--|--|--|--|--|--|--|--|--|--|----- bra.w bfc <main+0xb9e>
        dmax = -dmax;
     f5c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  >-----|--|-----|--|--|--|--|--|--|--|--|--|--|----> move.w d2,d1
     f5e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      sub.w a0,d1
    dmin = y1 - y0;
     f60:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      sub.w d7,d0
     f62:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      movea.w d0,a4
    if (dmax >= dmin)
     f64:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      cmp.w d0,d1
     f66:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  '--|----- bge.w c56 <main+0xbf8>
        if (x0 >= x1)
     f6a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  '-----|----> cmp.w a0,d2
     f6c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  ,-----|----- bcc.w 1140 <main+0x10e2>
     f70:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |     |      movea.w #3,a0
        eff1_swapr(dmax, dmin);
     f74:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |     |      exg d1,d0
     f76:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |     |      movea.w d0,a4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     f78:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  ,--|----> move.w d2,d0
     f7a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d0
     f7c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d7
     f80:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      add.w d0,d7
     f82:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d7
     f86:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w d7,68(sp)
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     f8a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d2
  asm("ror.w %[count],%[val]"
     f8e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     f90:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w a0,d0
     f92:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      or.w d2,d0
    derr = dmin - dmax;
     f94:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      adda.w a4,a4
     f96:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      movea.w a4,a6
     f98:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      suba.w d1,a6
    if (derr < 0)
     f9a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      clr.w d7
     f9c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      cmp.w a6,d7
     f9e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  +-----|--|--|--|-----|--|-----|--|--|--|--|--|--|--|--|--|--|----- ble.w c8a <main+0xc2c>
        currentLine->bltcon1 |= SIGNFLAG;
     fa2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  >--|--|-----|--|--|--|-----|--|-----|--|--|--|--|--|--|--|--|--|--|----> ori.w #64,d0
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     fa6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,a5.l),a0
     faa:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     fac:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     fae:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     fb0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      suba.l a5,a0
     fb2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     fb4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d2
     fb8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      lea 207e <eff1_lineBlits>,a5
     fbe:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w d2,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     fc2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     fc4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w d0,2(a0)
    currentLine->bltamod = derr - dmax;
     fc8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w a6,d0
     fca:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      sub.w d1,d0
     fcc:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w d0,8(a0)
    currentLine->bltbmod = dmin;
     fd0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     fd4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d1
     fd6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d1
     fda:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.w d1,20(a0)
    currentLine->bltapt = derr;
     fde:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      movea.w a6,a6
     fe0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     fe4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      movea.w 68(sp),a4
     fe8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      lea (0,a4,d5.l),a5
     fec:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     ff0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      adda.l a3,a4
     ff2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      move.l a4,16(a0)
            eff1_lineCount++;
     ff6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
     ff8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |     '--|--|--|--|--|--|--|--|--|--|----- bra.w cdc <main+0xc7e>
        dmax = -dmax;
     ffc:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |  |  '--|--|--|--|--|--|--|----> move.w d2,d4
     ffe:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |  |     |  |  |  |  |  |  |      sub.w a2,d4
    dmin = y1 - y0;
    1000:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |  |     |  |  |  |  |  |  |      sub.w d3,d0
    if (dmax >= dmin)
    1002:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |  |     |  |  |  |  |  |  |      cmp.w d0,d4
    1004:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |  |     |  |  |  |  |  |  '----- bge.w d22 <main+0xcc4>
        if (x0 >= x1)
    1008:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |  '-----|--|--|--|--|--|-------> cmp.w a2,d2
    100a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  ,----- bcc.w 117e <main+0x1120>
    100e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |      moveq #3,d6
        eff1_swapr(dmax, dmin);
    1010:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |      exg d4,d0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
    1012:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  ,-> muls.w #40,d3
    1016:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.w d2,d7
    1018:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   lsr.w #3,d7
    101a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   add.w d7,d3
    101c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    1020:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   andi.w #15,d2
  asm("ror.w %[count],%[val]"
    1024:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    1026:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   or.w d2,d6
    derr = dmin - dmax;
    1028:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   movea.w d0,a0
    102a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   adda.w d0,a0
    102c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.w a0,d7
    102e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   sub.w d4,d7
    if (derr < 0)
    1030:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  +--|-----|--|--------|--------|--|--|--|--|--|--|--|-- bpl.w d4c <main+0xcee>
        currentLine->bltcon1 |= SIGNFLAG;
    1034:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     >--|--|--|-----|--|--------|--------|--|--|--|--|--|--|--|-> ori.w #64,d6
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    1038:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.l d1,d0
    103a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   add.l d1,d0
    103c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   add.l d1,d0
    103e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   add.l d0,d0
    1040:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   add.l d0,d0
    1042:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   sub.l d1,d0
    1044:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   add.l d0,d0
    1046:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   ori.w #2890,d2
    104a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   lea 207e <eff1_lineBlits>,a2
    1050:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.w d2,(0,a2,d0.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    1054:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.w d6,(2,a2,d0.l)
    currentLine->bltamod = derr - dmax;
    1058:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   movea.w d7,a4
    105a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   suba.w d4,a4
    105c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.w a4,(8,a2,d0.l)
    currentLine->bltbmod = dmin;
    1060:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.w a0,(10,a2,d0.l)
    currentLine->bltsize = (dmax << 6) + 66;
    1064:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   lsl.w #6,d4
    1066:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   addi.w #66,d4
    106a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.w d4,(20,a2,d0.l)
    currentLine->bltapt = derr;
    106e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   movea.w d7,a5
    1070:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.l a5,(4,a2,d0.l)
    currentLine->bltcpt = (APTR) dst + offset;
    1074:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   movea.w d3,a0
    1076:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   lea (0,a0,d5.l),a6
    107a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.l a6,(12,a2,d0.l)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
    107e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   adda.l a0,a3
    1080:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   move.l a3,(16,a2,d0.l)
            eff1_lineCount++;
    1084:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        |        |  |  |  |  |  |  |  |   addq.w #1,a1
    1086:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  |        '--------|--|--|--|--|--|--|--|-- bra.w d9a <main+0xd3c>
        eff1_swapr(x0, x1);
    108a:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |  '-----------------|--|--|--|--|--|--|--|-> exg d2,d1
    108c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |                    |  |  |  |  |  |  |  |   movea.w d1,a0
        eff1_swapr(y0, y1);
    108e:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |                    |  |  |  |  |  |  |  |   move.w d6,d0
    1090:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |                    |  |  |  |  |  |  |  |   exg d0,a4
    1092:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |                    |  |  |  |  |  |  |  |   move.w a4,d7
    dmax = x1 - x0;
    1094:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |                    |  |  |  |  |  |  |  |   move.w a0,d1
    1096:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     |                    |  |  |  |  |  |  |  |   sub.w d2,d1
    if (dmax < 0)
    1098:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  |     '--------------------|--|--|--|--|--|--|--|-- bpl.w c4c <main+0xbee>
    109c:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |  |  '--------------------------|--|--|--|--|--|--|--|-- bra.w f5c <main+0xefe>
        eff1_swapr(x0, x1);
    10a0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |  '--|--|--|-----|--|--|-----------------------------|--|--|--|--|--|--|--|-> move.w d0,d4
    10a2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   movea.w d2,a0
    10a4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   exg d4,a0
    10a6:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w d4,d1
    10a8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w a0,d4
        eff1_swapr(y0, y1);
    10aa:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   movea.w a4,a0
    10ac:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   exg d6,a0
    10ae:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w d6,d3
    dmax = x1 - x0;
    10b0:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w d4,d0
    10b2:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |                             |  |  |  |  |  |  |  |   sub.w d1,d0
    if (dmax < 0)
    10b4:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  |  '-----|--|--|-----|--|--|-----------------------------|--|--|--|--|--|--|--|-- bpl.w b76 <main+0xb18>
    10b8:	|  |  |  |  |  |        |  |  |  |  |  |  |  |  |  '--------|--|--|-----|--|--|-----------------------------|--|--|--|--|--|--|--|-- bra.w ec6 <main+0xe68>
        eff1_swapr(x0, x1);
    10bc:	|  |  |  |  |  |        |  |  |  |  |  '--|--|--|-----------|--|--|-----|--|--|-----------------------------|--|--|--|--|--|--|--|-> movea.w d4,a4
    10be:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   exg d0,a4
    10c0:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w d0,d1
    10c2:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w a4,d7
        eff1_swapr(y0, y1);
    10c4:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w a0,d0
    10c6:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   movea.w d6,a0
    10c8:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   exg d0,a0
    10ca:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w d0,d2
    dmax = x1 - x0;
    10cc:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   move.w d7,d0
    10ce:	|  |  |  |  |  |        |  |  |  |  |     |  |  |           |  |  |     |  |  |                             |  |  |  |  |  |  |  |   sub.w d1,d0
    if (dmax < 0)
    10d0:	|  |  |  |  |  |        |  |  |  '--|-----|--|--|-----------|--|--|-----|--|--|-----------------------------|--|--|--|--|--|--|--|-- bpl.w a92 <main+0xa34>
    10d4:	|  |  |  |  |  |        '--|--|-----|-----|--|--|-----------|--|--|-----|--|--|-----------------------------|--|--|--|--|--|--|--|-- bra.w e30 <main+0xdd2>
        if (x0 >= x1)
    10d8:	|  |  |  |  |  |           |  |     |     |  |  |           |  |  |     |  |  |                             '--|--|--|--|--|--|--|-> moveq #11,d7
        eff1_swapr(dmax, dmin);
    10da:	|  |  |  |  |  |           |  |     |     |  |  |           |  |  |     |  |  |                                |  |  |  |  |  |  |   exg d0,a0
    10dc:	|  |  |  |  |  |           |  |     |     |  |  |           |  |  |     |  |  |                                |  |  |  |  |  |  |   movea.w a0,a4
    10de:	|  |  |  |  |  |           |  |     |     |  |  |           |  |  |     |  |  |                                '--|--|--|--|--|--|-- bra.w e4a <main+0xdec>
        if (x0 >= x1)
    10e2:	|  |  |  |  |  |           |  '-----|-----|--|--|-----------|--|--|-----|--|--|-----------------------------------|--|--|--|--|--|-> moveq #19,d7
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
    10e4:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   move.w d1,d4
    10e6:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   lsr.w #3,d4
    10e8:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   muls.w #40,d2
    10ec:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   add.w d4,d2
    10ee:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    10f2:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   andi.w #15,d1
  asm("ror.w %[count],%[val]"
    10f6:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    10f8:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   or.w d1,d7
    derr = dmin - dmax;
    10fa:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   adda.w a4,a4
    10fc:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   movea.w a4,a6
    10fe:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   suba.w d0,a6
    if (derr < 0)
    1100:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   clr.w d4
    1102:	|  |  |  |  |  |           |        |     |  |  |           |  |  |     |  |  |                                   |  |  |  |  |  |   cmp.w a6,d4
    1104:	|  |  |  |  |  |           |        '-----|--|--|-----------|--|--|-----|--|--|-----------------------------------|--|--|--|--|--|-- ble.w ac8 <main+0xa6a>
    1108:	|  |  |  |  |  |           '--------------|--|--|-----------|--|--|-----|--|--|-----------------------------------|--|--|--|--|--|-- bra.w e6e <main+0xe10>
        if (x0 >= x1)
    110c:	|  |  |  |  |  |                          |  |  |           |  |  |     |  |  |                                   '--|--|--|--|--|-> moveq #11,d4
        eff1_swapr(dmax, dmin);
    110e:	|  |  |  |  |  |                          |  |  |           |  |  |     |  |  |                                      |  |  |  |  |   exg d0,a0
    1110:	|  |  |  |  |  |                          |  |  |           |  |  |     |  |  |                                      |  |  |  |  |   move.w a0,d6
    1112:	|  |  |  |  |  |                          |  |  |           |  |  |     |  |  |                                      '--|--|--|--|-- bra.w ee0 <main+0xe82>
        if (x0 >= x1)
    1116:	|  |  |  |  |  |                          |  '--|-----------|--|--|-----|--|--|-----------------------------------------|--|--|--|-> moveq #19,d4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
    1118:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   move.w d1,d2
    111a:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   lsr.w #3,d2
    111c:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   muls.w #40,d3
    1120:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   add.w d2,d3
    1122:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    1126:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   andi.w #15,d1
  asm("ror.w %[count],%[val]"
    112a:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    112c:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   or.w d1,d4
    derr = dmin - dmax;
    112e:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   add.w d6,d6
    1130:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   movea.w d6,a6
    1132:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   suba.w d0,a6
    if (derr < 0)
    1134:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   clr.w d2
    1136:	|  |  |  |  |  |                          |     |           |  |  |     |  |  |                                         |  |  |  |   cmp.w a6,d2
    1138:	|  |  |  |  |  |                          |     '-----------|--|--|-----|--|--|-----------------------------------------|--|--|--|-- ble.w bac <main+0xb4e>
    113c:	|  |  |  |  |  |                          '-----------------|--|--|-----|--|--|-----------------------------------------|--|--|--|-- bra.w f04 <main+0xea6>
        if (x0 >= x1)
    1140:	|  |  |  |  |  |                                            |  |  |     |  |  |                                         '--|--|--|-> movea.w #11,a0
        eff1_swapr(dmax, dmin);
    1144:	|  |  |  |  |  |                                            |  |  |     |  |  |                                            |  |  |   exg d1,d0
    1146:	|  |  |  |  |  |                                            |  |  |     |  |  |                                            |  |  |   movea.w d0,a4
    1148:	|  |  |  |  |  |                                            |  |  |     |  |  |                                            '--|--|-- bra.w f78 <main+0xf1a>
        if (x0 >= x1)
    114c:	|  |  |  |  |  |                                            |  '--|-----|--|--|-----------------------------------------------|--|-> movea.w #19,a0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
    1150:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   move.w d2,d0
    1152:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   lsr.w #3,d0
    1154:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   muls.w #40,d7
    1158:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   add.w d0,d7
    115a:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   andi.w #-2,d7
    115e:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   move.w d7,68(sp)
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    1162:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   andi.w #15,d2
  asm("ror.w %[count],%[val]"
    1166:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    1168:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   move.w a0,d0
    116a:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   or.w d2,d0
    derr = dmin - dmax;
    116c:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   adda.w a4,a4
    116e:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   movea.w a4,a6
    1170:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   suba.w d1,a6
    if (derr < 0)
    1172:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   clr.w d7
    1174:	|  |  |  |  |  |                                            |     |     |  |  |                                               |  |   cmp.w a6,d7
    1176:	|  |  |  |  |  |                                            |     '-----|--|--|-----------------------------------------------|--|-- ble.w c8a <main+0xc2c>
    117a:	|  |  |  |  |  |                                            '-----------|--|--|-----------------------------------------------|--|-- bra.w fa2 <main+0xf44>
    117e:	|  |  |  |  |  |                                                        |  |  |                                               '--|-> moveq #11,d6
        eff1_swapr(dmax, dmin);
    1180:	|  |  |  |  |  |                                                        |  |  |                                                  |   exg d4,d0
    1182:	|  |  |  |  |  |                                                        |  |  |                                                  '-- bra.w 1012 <main+0xfb4>
    1186:	|  |  |  |  |  |                                                        |  '--|----------------------------------------------------> moveq #19,d6
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
    1188:	|  |  |  |  |  |                                                        |     |                                                      muls.w #40,d3
    118c:	|  |  |  |  |  |                                                        |     |                                                      move.w d2,d7
    118e:	|  |  |  |  |  |                                                        |     |                                                      lsr.w #3,d7
    1190:	|  |  |  |  |  |                                                        |     |                                                      add.w d7,d3
    1192:	|  |  |  |  |  |                                                        |     |                                                      andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    1196:	|  |  |  |  |  |                                                        |     |                                                      andi.w #15,d2
  asm("ror.w %[count],%[val]"
    119a:	|  |  |  |  |  |                                                        |     |                                                      ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    119c:	|  |  |  |  |  |                                                        |     |                                                      or.w d2,d6
    derr = dmin - dmax;
    119e:	|  |  |  |  |  |                                                        |     |                                                      movea.w d0,a0
    11a0:	|  |  |  |  |  |                                                        |     |                                                      adda.w d0,a0
    11a2:	|  |  |  |  |  |                                                        |     |                                                      move.w a0,d7
    11a4:	|  |  |  |  |  |                                                        |     |                                                      sub.w d4,d7
    if (derr < 0)
    11a6:	|  |  |  |  |  |                                                        |     '----------------------------------------------------- bpl.w d4c <main+0xcee>
    11aa:	|  |  |  |  |  |                                                        '----------------------------------------------------------- bra.w 1034 <main+0xfd6>
		Exit(0);
    11ae:	>--|--|--|--|--|-------------------------------------------------------------------------------------------------------------------> suba.l a6,a6
    11b0:	|  |  |  |  |  |                                                                                                                     moveq #0,d1
    11b2:	|  |  |  |  |  |                                                                                                                     jsr -144(a6)
	KPrintF("Hello debugger from Amiga!\n");
    11b6:	|  |  |  |  |  |                                                                                                                     pea 195a <PutChar+0x126>
    11bc:	|  |  |  |  |  |                                                                                                                     jsr 13ec <KPrintF>
	Write(Output(), (APTR)"Hello console!\n", 15);
    11c2:	|  |  |  |  |  |                                                                                                                     movea.l 2946 <DOSBase>,a6
    11c8:	|  |  |  |  |  |                                                                                                                     jsr -60(a6)
    11cc:	|  |  |  |  |  |                                                                                                                     movea.l 2946 <DOSBase>,a6
    11d2:	|  |  |  |  |  |                                                                                                                     move.l d0,d1
    11d4:	|  |  |  |  |  |                                                                                                                     move.l #6518,d2
    11da:	|  |  |  |  |  |                                                                                                                     moveq #15,d3
    11dc:	|  |  |  |  |  |                                                                                                                     jsr -48(a6)
	Delay(50);
    11e0:	|  |  |  |  |  |                                                                                                                     movea.l 2946 <DOSBase>,a6
    11e6:	|  |  |  |  |  |                                                                                                                     moveq #50,d1
    11e8:	|  |  |  |  |  |                                                                                                                     jsr -198(a6)
	warpmode(1);
    11ec:	|  |  |  |  |  |                                                                                                                     pea 1 <_start+0x1>
    11f0:	|  |  |  |  |  |                                                                                                                     lea 1516 <warpmode>,a2
    11f6:	|  |  |  |  |  |                                                                                                                     jsr (a2)
    warpmode(0);
    11f8:	|  |  |  |  |  |                                                                                                                     clr.l -(sp)
    11fa:	|  |  |  |  |  |                                                                                                                     jsr (a2)
	Forbid();
    11fc:	|  |  |  |  |  |                                                                                                                     movea.l 294a <SysBase>,a6
    1202:	|  |  |  |  |  |                                                                                                                     jsr -132(a6)
	SystemADKCON=custom->adkconr;
    1206:	|  |  |  |  |  |                                                                                                                     movea.l 2942 <custom>,a0
    120c:	|  |  |  |  |  |                                                                                                                     move.w 16(a0),d0
    1210:	|  |  |  |  |  |                                                                                                                     move.w d0,292e <SystemADKCON>
	SystemInts=custom->intenar;
    1216:	|  |  |  |  |  |                                                                                                                     move.w 28(a0),d0
    121a:	|  |  |  |  |  |                                                                                                                     move.w d0,2932 <SystemInts>
	SystemDMA=custom->dmaconr;
    1220:	|  |  |  |  |  |                                                                                                                     move.w 2(a0),d0
    1224:	|  |  |  |  |  |                                                                                                                     move.w d0,2930 <SystemDMA>
	ActiView=GfxBase->ActiView; //store current view
    122a:	|  |  |  |  |  |                                                                                                                     movea.l 293c <GfxBase>,a6
    1230:	|  |  |  |  |  |                                                                                                                     move.l 34(a6),292a <ActiView>
	LoadView(0);
    1238:	|  |  |  |  |  |                                                                                                                     suba.l a1,a1
    123a:	|  |  |  |  |  |                                                                                                                     jsr -222(a6)
	WaitTOF();
    123e:	|  |  |  |  |  |                                                                                                                     movea.l 293c <GfxBase>,a6
    1244:	|  |  |  |  |  |                                                                                                                     jsr -270(a6)
	WaitTOF();
    1248:	|  |  |  |  |  |                                                                                                                     movea.l 293c <GfxBase>,a6
    124e:	|  |  |  |  |  |                                                                                                                     jsr -270(a6)
	sup_waitVBL();
    1252:	|  |  |  |  |  |                                                                                                                     jsr 172e <sup_waitVBL>
	sup_waitVBL();
    1258:	|  |  |  |  |  |                                                                                                                     jsr 172e <sup_waitVBL>
	OwnBlitter();
    125e:	|  |  |  |  |  |                                                                                                                     movea.l 293c <GfxBase>,a6
    1264:	|  |  |  |  |  |                                                                                                                     jsr -456(a6)
	WaitBlit();
    1268:	|  |  |  |  |  |                                                                                                                     movea.l 293c <GfxBase>,a6
    126e:	|  |  |  |  |  |                                                                                                                     jsr -228(a6)
	Disable();
    1272:	|  |  |  |  |  |                                                                                                                     movea.l 294a <SysBase>,a6
    1278:	|  |  |  |  |  |                                                                                                                     jsr -120(a6)
	custom->intena=0x7fff;//disable all interrupts
    127c:	|  |  |  |  |  |                                                                                                                     movea.l 2942 <custom>,a0
    1282:	|  |  |  |  |  |                                                                                                                     move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
    1288:	|  |  |  |  |  |                                                                                                                     move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
    128e:	|  |  |  |  |  |                                                                                                                     move.w #32767,150(a0)
    1294:	|  |  |  |  |  |                                                                                                                     lea 12(sp),sp
	for(int a=0;a<32;a++)
    1298:	|  |  |  |  |  |                                                                                                                     moveq #0,d1
    129a:	|  |  |  |  '--|-------------------------------------------------------------------------------------------------------------------- bra.w 190 <main+0x132>
		Exit(0);
    129e:	|  |  '--|-----|-------------------------------------------------------------------------------------------------------------------> movea.l 2946 <DOSBase>,a6
    12a4:	|  |     |     |                                                                                                                     moveq #0,d1
    12a6:	|  |     |     |                                                                                                                     jsr -144(a6)
	DOSBase = (struct DosLibrary*)OpenLibrary((CONST_STRPTR)"dos.library", 0);
    12aa:	|  |     |     |                                                                                                                     movea.l 294a <SysBase>,a6
    12b0:	|  |     |     |                                                                                                                     lea 194e <PutChar+0x11a>,a1
    12b6:	|  |     |     |                                                                                                                     moveq #0,d0
    12b8:	|  |     |     |                                                                                                                     jsr -552(a6)
    12bc:	|  |     |     |                                                                                                                     move.l d0,2946 <DOSBase>
	if (!DOSBase)
    12c2:	|  '-----|-----|-------------------------------------------------------------------------------------------------------------------- bne.w ac <main+0x4e>
    12c6:	'--------|-----|-------------------------------------------------------------------------------------------------------------------- bra.w 11ae <main+0x1150>
	APTR vbr = 0;
    12ca:	         '-----|-------------------------------------------------------------------------------------------------------------------> moveq #0,d0
	VBR=GetVBR();
    12cc:	               |                                                                                                                     move.l d0,2938 <VBR>
	return *(volatile APTR*)(((UBYTE*)VBR)+0x6c);
    12d2:	               |                                                                                                                     movea.l 2938 <VBR>,a0
    12d8:	               |                                                                                                                     move.l 108(a0),d0
	SystemIrq=GetInterruptHandler(); //store interrupt register
    12dc:	               |                                                                                                                     move.l d0,2934 <SystemIrq>
	sup_waitVBL();
    12e2:	               |                                                                                                                     jsr 172e <sup_waitVBL>
    custom->dmacon = 0x83ff;
    12e8:	               |                                                                                                                     movea.l 2942 <custom>,a0
    12ee:	               |                                                                                                                     move.w #-31745,150(a0)
	custom->intena=0xc020;//Enable vblank
    12f4:	               |                                                                                                                     move.w #-16352,154(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
    12fa:	               |                                                                                                                     movea.l 2938 <VBR>,a1
    1300:	               |                                                                                                                     move.l #5058,108(a1)
	custom->intena = INTF_SETCLR | INTF_INTEN | INTF_VERTB;
    1308:	               |                                                                                                                     move.w #-16352,154(a0)
	custom->intreq=(1<<INTB_VERTB);//reset vbl req
    130e:	               |                                                                                                                     move.w #32,156(a0)
    1314:	               |                                                                                                                     pea 1986 <PutChar+0x152>
    131a:	               |                                                                                                                     jsr 13ec <KPrintF>
    KPrintF("Effect001 started!\n");
    1320:	               |                                                                                                                     pea 199d <PutChar+0x169>
    1326:	               |                                                                                                                     jsr 13ec <KPrintF>
    eff1_screenBuffer = eff1_initScreenBuffer(0x0);
    132c:	               |                                                                                                                     lea 145e <eff1_initScreenBuffer.constprop.0>,a2
    1332:	               |                                                                                                                     jsr (a2)
    1334:	               |                                                                                                                     move.l d0,291c <eff1_screenBuffer>
    eff1_dumpyard = eff1_initScreenBuffer(0x0);
    133a:	               |                                                                                                                     jsr (a2)
    133c:	               |                                                                                                                     move.l d0,2918 <eff1_dumpyard>
    eff1_linedrawbuffer[0] = eff1_initScreenBuffer(0x0);
    1342:	               |                                                                                                                     jsr (a2)
    1344:	               |                                                                                                                     move.l d0,2920 <eff1_linedrawbuffer>
    eff1_linedrawbuffer[1] = eff1_initScreenBuffer(0x0);
    134a:	               |                                                                                                                     jsr (a2)
    134c:	               |                                                                                                                     move.l d0,2924 <eff1_linedrawbuffer+0x4>
    debug_register_bitmap(eff1_screenBuffer, "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1352:	               |                                                                                                                     pea 19b1 <PutChar+0x17d>
    1358:	               |                                                                                                                     move.l 291c <eff1_screenBuffer>,-(sp)
    135e:	               |                                                                                                                     lea 1680 <debug_register_bitmap.constprop.0>,a2
    1364:	               |                                                                                                                     jsr (a2)
    debug_register_bitmap(eff1_dumpyard, "dumpyard.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1366:	               |                                                                                                                     pea 19c3 <PutChar+0x18f>
    136c:	               |                                                                                                                     move.l 2918 <eff1_dumpyard>,-(sp)
    1372:	               |                                                                                                                     jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[0], "linedrawbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1374:	               |                                                                                                                     pea 19d0 <PutChar+0x19c>
    137a:	               |                                                                                                                     move.l 2920 <eff1_linedrawbuffer>,-(sp)
    1380:	               |                                                                                                                     jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[1], "linedrawbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1382:	               |                                                                                                                     lea 28(sp),sp
    1386:	               |                                                                                                                     move.l #6628,(sp)
    138c:	               |                                                                                                                     move.l 2924 <eff1_linedrawbuffer+0x4>,-(sp)
    1392:	               |                                                                                                                     jsr (a2)
    UWORD highword = (ULONG)eff1_screenBuffer >> 16;
    1394:	               |                                                                                                                     move.l 291c <eff1_screenBuffer>,d0
    139a:	               |                                                                                                                     move.l d0,d1
    139c:	               |                                                                                                                     clr.w d1
    139e:	               |                                                                                                                     swap d1
    13a0:	               |                                                                                                                     move.w d1,2044 <eff1_copperList+0x6>
    UWORD lowword = (ULONG)eff1_screenBuffer & 0xffff;
    13a6:	               |                                                                                                                     move.w d0,2048 <eff1_copperList+0xa>
    custom->cop1lc = (ULONG)eff1_copperList;
    13ac:	               |                                                                                                                     move.l #8254,dff080 <amiga.c.1a16882c+0xdf518d>
}
    13b6:	               |                                                                                                                     addq.l #8,sp
    13b8:	               '-------------------------------------------------------------------------------------------------------------------- bra.w 2be <main+0x260>

000013bc <SupervisorGetVBR>:
	__asm__ volatile(".short 0x4e7a, 0x0801"); // movec.l vbr, d0
    13bc:	.short 0x4e7a
    13be:	btst #115,d1

000013c2 <interruptHandler>:
static __attribute__((interrupt)) void interruptHandler() {
    13c2:	move.l a0,-(sp)
    13c4:	move.l d0,-(sp)
	custom->intreq=(1<<INTB_VERTB); custom->intreq=(1<<INTB_VERTB); //reset vbl req. twice for a4000 bug.
    13c6:	movea.l 2942 <custom>,a0
    13cc:	move.w #32,156(a0)
    13d2:	move.w #32,156(a0)
	frameCounter++;
    13d8:	move.w 2940 <frameCounter>,d0
    13de:	addq.w #1,d0
    13e0:	move.w d0,2940 <frameCounter>
}
    13e6:	move.l (sp)+,d0
    13e8:	movea.l (sp)+,a0
    13ea:	rte

000013ec <KPrintF>:
void KPrintF(const char* fmt, ...) {
    13ec:	    lea -128(sp),sp
    13f0:	    movem.l a2-a3/a6,-(sp)
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
    13f4:	    move.w f0ff60 <amiga.c.1a16882c+0xf0606d>,d0
    13fa:	    cmpi.w #20153,d0
    13fe:	,-- beq.s 142a <KPrintF+0x3e>
    1400:	|   cmpi.w #-24562,d0
    1404:	+-- beq.s 142a <KPrintF+0x3e>
		RawDoFmt((CONST_STRPTR)fmt, vl, KPutCharX, 0);
    1406:	|   movea.l 294a <SysBase>,a6
    140c:	|   movea.l 144(sp),a0
    1410:	|   lea 148(sp),a1
    1414:	|   lea 1826 <KPutCharX>,a2
    141a:	|   suba.l a3,a3
    141c:	|   jsr -522(a6)
}
    1420:	|   movem.l (sp)+,a2-a3/a6
    1424:	|   lea 128(sp),sp
    1428:	|   rts
		RawDoFmt((CONST_STRPTR)fmt, vl, PutChar, temp);
    142a:	'-> movea.l 294a <SysBase>,a6
    1430:	    movea.l 144(sp),a0
    1434:	    lea 148(sp),a1
    1438:	    lea 1834 <PutChar>,a2
    143e:	    lea 12(sp),a3
    1442:	    jsr -522(a6)
		UaeDbgLog(86, temp);
    1446:	    move.l a3,-(sp)
    1448:	    pea 56 <_start+0x56>
    144c:	    jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
    1452:	    addq.l #8,sp
}
    1454:	    movem.l (sp)+,a2-a3/a6
    1458:	    lea 128(sp),sp
    145c:	    rts

0000145e <eff1_initScreenBuffer.constprop.0>:
ULONG *eff1_initScreenBuffer(ULONG pattern)
    145e:	       move.l a6,-(sp)
    1460:	       move.l a2,-(sp)
    ULONG *retval = AllocMem( bytesize+12, requirements );
    1462:	       movea.l 294a <SysBase>,a6
    1468:	       move.l #10252,d0
    146e:	       moveq #2,d1
    1470:	       jsr -198(a6)
    1474:	       movea.l d0,a2
    if( retval == 0) {
    1476:	       tst.l d0
    1478:	   ,-- beq.s 14d2 <eff1_initScreenBuffer.constprop.0+0x74>
    retval[0] = 0xDEADBEEF;
    147a:	   |   move.l #-559038737,(a2)
    retval[1] = bytesize;
    1480:	   |   move.l #10240,4(a2)
    retval += 2;
    1488:	   |   move.l a2,d0
    148a:	   |   addq.l #8,d0
    *endmarker = 0xBEEFDEAD;
    148c:	   |   move.l #-1091576147,10248(a2)
    1494:	   |   move.l a2,d1
    1496:	   |   addi.l #10248,d1
    149c:	   |   movea.l d0,a0

void sup_fillLong( ULONG *target, ULONG pattern, ULONG lines,
                                            ULONG linelength, ULONG mod ) {
  for( ULONG i=0;i<lines; i++) {
    for( ULONG i2=0;i2<linelength;i2++)
      *target++ = pattern;
    149e:	,--|-> clr.l (a0)
    14a0:	|  |   clr.l 4(a0)
    14a4:	|  |   clr.l 8(a0)
    14a8:	|  |   clr.l 12(a0)
    14ac:	|  |   clr.l 16(a0)
    14b0:	|  |   clr.l 20(a0)
    14b4:	|  |   clr.l 24(a0)
    14b8:	|  |   clr.l 28(a0)
    14bc:	|  |   clr.l 32(a0)
    14c0:	|  |   lea 40(a0),a0
    14c4:	|  |   clr.l -4(a0)
  for( ULONG i=0;i<lines; i++) {
    14c8:	|  |   cmpa.l d1,a0
    14ca:	+--|-- bne.s 149e <eff1_initScreenBuffer.constprop.0+0x40>
}
    14cc:	|  |   movea.l (sp)+,a2
    14ce:	|  |   movea.l (sp)+,a6
    14d0:	|  |   rts
        KPrintF("sup_AllocVec: Allocation of ram failed. Reboot recommended\n", 40);
    14d2:	|  '-> pea 28 <_start+0x28>
    14d6:	|      pea 1838 <PutChar+0x4>
    14dc:	|      jsr 13ec <KPrintF>
        Exit(1);
    14e2:	|      movea.l 2946 <DOSBase>,a6
    14e8:	|      moveq #1,d1
    14ea:	|      jsr -144(a6)
    14ee:	|      addq.l #8,sp
    retval[0] = 0xDEADBEEF;
    14f0:	|      move.l #-559038737,(a2)
    retval[1] = bytesize;
    14f6:	|      move.l #10240,4(a2)
    retval += 2;
    14fe:	|      move.l a2,d0
    1500:	|      addq.l #8,d0
    *endmarker = 0xBEEFDEAD;
    1502:	|      move.l #-1091576147,10248(a2)
    150a:	|      move.l a2,d1
    150c:	|      addi.l #10248,d1
    1512:	|      movea.l d0,a0
    1514:	'----- bra.s 149e <eff1_initScreenBuffer.constprop.0+0x40>

00001516 <warpmode>:
	count = __fini_array_end - __fini_array_start;
	for (i = count; i > 0; i--)
		__fini_array_start[i - 1]();
}

void warpmode(int on) { // bool
    1516:	       subq.l #4,sp
    1518:	       move.l a5,-(sp)
	long(*UaeConf)(long mode, int index, const char* param, int param_len, char* outbuf, int outbuf_len);
	UaeConf = (long(*)(long, int, const char*, int, char*, int))0xf0ff60;
	if(*((UWORD *)UaeConf) == 0x4eb9 || *((UWORD *)UaeConf) == 0xa00e) {
    151a:	       move.w f0ff60 <amiga.c.1a16882c+0xf0606d>,d0
    1520:	       cmpi.w #20153,d0
    1524:	   ,-- beq.s 1532 <warpmode+0x1c>
    1526:	   |   cmpi.w #-24562,d0
    152a:	   +-- beq.s 1532 <warpmode+0x1c>
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
	}
}
    152c:	   |   movea.l (sp)+,a5
    152e:	   |   addq.l #4,sp
    1530:	   |   rts
		UaeConf(82, -1, on ? "cpu_speed max" : "cpu_speed real", 0, &outbuf, 1);
    1532:	   '-> tst.l 12(sp)
    1536:	,----- beq.w 15de <warpmode+0xc8>
    153a:	|      pea 1 <_start+0x1>
    153e:	|      lea 11(sp),a5
    1542:	|      move.l a5,-(sp)
    1544:	|      clr.l -(sp)
    1546:	|      pea 18e2 <PutChar+0xae>
    154c:	|      pea ffffffff <amiga.c.1a16882c+0xffff610c>
    1550:	|      pea 52 <_start+0x52>
    1554:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
    155a:	|      pea 1 <_start+0x1>
    155e:	|      move.l a5,-(sp)
    1560:	|      clr.l -(sp)
    1562:	|      pea 18f0 <PutChar+0xbc>
    1568:	|      pea ffffffff <amiga.c.1a16882c+0xffff610c>
    156c:	|      pea 52 <_start+0x52>
    1570:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
    1576:	|      lea 48(sp),sp
    157a:	|      pea 1 <_start+0x1>
    157e:	|      move.l a5,-(sp)
    1580:	|      clr.l -(sp)
    1582:	|      pea 1906 <PutChar+0xd2>
    1588:	|      pea ffffffff <amiga.c.1a16882c+0xffff610c>
    158c:	|      pea 52 <_start+0x52>
    1590:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
    1596:	|      pea 1 <_start+0x1>
    159a:	|      move.l a5,-(sp)
    159c:	|      clr.l -(sp)
    159e:	|      pea 1923 <PutChar+0xef>
    15a4:	|      pea ffffffff <amiga.c.1a16882c+0xffff610c>
    15a8:	|      pea 52 <_start+0x52>
    15ac:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
    15b2:	|      lea 48(sp),sp
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
    15b6:	|      move.l #6260,d0
    15bc:	|      pea 1 <_start+0x1>
    15c0:	|      move.l a5,-(sp)
    15c2:	|      clr.l -(sp)
    15c4:	|      move.l d0,-(sp)
    15c6:	|      pea ffffffff <amiga.c.1a16882c+0xffff610c>
    15ca:	|      pea 52 <_start+0x52>
    15ce:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
}
    15d4:	|      lea 24(sp),sp
    15d8:	|  ,-> movea.l (sp)+,a5
    15da:	|  |   addq.l #4,sp
    15dc:	|  |   rts
		UaeConf(82, -1, on ? "cpu_speed max" : "cpu_speed real", 0, &outbuf, 1);
    15de:	'--|-> pea 1 <_start+0x1>
    15e2:	   |   lea 11(sp),a5
    15e6:	   |   move.l a5,-(sp)
    15e8:	   |   clr.l -(sp)
    15ea:	   |   pea 1889 <PutChar+0x55>
    15f0:	   |   pea ffffffff <amiga.c.1a16882c+0xffff610c>
    15f4:	   |   pea 52 <_start+0x52>
    15f8:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
    15fe:	   |   pea 1 <_start+0x1>
    1602:	   |   move.l a5,-(sp)
    1604:	   |   clr.l -(sp)
    1606:	   |   pea 1898 <PutChar+0x64>
    160c:	   |   pea ffffffff <amiga.c.1a16882c+0xffff610c>
    1610:	   |   pea 52 <_start+0x52>
    1614:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
    161a:	   |   lea 48(sp),sp
    161e:	   |   pea 1 <_start+0x1>
    1622:	   |   move.l a5,-(sp)
    1624:	   |   clr.l -(sp)
    1626:	   |   pea 18ad <PutChar+0x79>
    162c:	   |   pea ffffffff <amiga.c.1a16882c+0xffff610c>
    1630:	   |   pea 52 <_start+0x52>
    1634:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
    163a:	   |   pea 1 <_start+0x1>
    163e:	   |   move.l a5,-(sp)
    1640:	   |   clr.l -(sp)
    1642:	   |   pea 18c9 <PutChar+0x95>
    1648:	   |   pea ffffffff <amiga.c.1a16882c+0xffff610c>
    164c:	   |   pea 52 <_start+0x52>
    1650:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
    1656:	   |   lea 48(sp),sp
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
    165a:	   |   move.l #6270,d0
    1660:	   |   pea 1 <_start+0x1>
    1664:	   |   move.l a5,-(sp)
    1666:	   |   clr.l -(sp)
    1668:	   |   move.l d0,-(sp)
    166a:	   |   pea ffffffff <amiga.c.1a16882c+0xffff610c>
    166e:	   |   pea 52 <_start+0x52>
    1672:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
}
    1678:	   |   lea 24(sp),sp
    167c:	   '-- bra.w 15d8 <warpmode+0xc2>

00001680 <debug_register_bitmap.constprop.0>:
	while(*source && --num > 0)
		*destination++ = *source++;
	*destination = '\0';
}

void debug_register_bitmap(const void* addr, const char* name, short width, short height, short numPlanes, unsigned short flags) {
    1680:	       link.w a5,#-56
    1684:	       move.l a2,-(sp)
    1686:	       movea.l 12(a5),a1
	struct debug_resource resource = {
    168a:	       clr.l -42(a5)
    168e:	       clr.l -38(a5)
    1692:	       clr.l -34(a5)
    1696:	       clr.l -30(a5)
    169a:	       clr.l -26(a5)
    169e:	       clr.l -22(a5)
    16a2:	       clr.l -18(a5)
    16a6:	       clr.l -14(a5)
    16aa:	       clr.w -10(a5)
    16ae:	       move.l 8(a5),-50(a5)
    16b4:	       move.l #10240,-46(a5)
    16bc:	       clr.w -8(a5)
    16c0:	       move.w #320,-6(a5)
    16c6:	       move.w #256,-4(a5)
    16cc:	       move.w #1,-2(a5)
	while(*source && --num > 0)
    16d2:	       move.b (a1),d0
    16d4:	       lea -42(a5),a0
    16d8:	,----- beq.s 16f0 <debug_register_bitmap.constprop.0+0x70>
    16da:	|      lea -11(a5),a2
    16de:	|      move.l a2,-54(a5)
		*destination++ = *source++;
    16e2:	|  ,-> addq.l #1,a1
    16e4:	|  |   move.b d0,(a0)+
	while(*source && --num > 0)
    16e6:	|  |   move.b (a1),d0
    16e8:	+--|-- beq.s 16f0 <debug_register_bitmap.constprop.0+0x70>
    16ea:	|  |   cmpa.l -54(a5),a0
    16ee:	|  '-- bne.s 16e2 <debug_register_bitmap.constprop.0+0x62>
	*destination = '\0';
    16f0:	'----> clr.b (a0)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
    16f2:	       move.w f0ff60 <amiga.c.1a16882c+0xf0606d>,d0
    16f8:	       cmpi.w #20153,d0
    16fc:	   ,-- beq.s 170c <debug_register_bitmap.constprop.0+0x8c>
    16fe:	   |   cmpi.w #-24562,d0
    1702:	   +-- beq.s 170c <debug_register_bitmap.constprop.0+0x8c>
	if (flags & debug_resource_bitmap_masked)
		resource.size *= 2;

	my_strncpy(resource.name, name, sizeof(resource.name));
	debug_cmd(barto_cmd_register_resource, (unsigned int)&resource, 0, 0);
}
    1704:	   |   movea.l -60(a5),a2
    1708:	   |   unlk a5
    170a:	   |   rts
		UaeLib(88, arg1, arg2, arg3, arg4);
    170c:	   '-> clr.l -(sp)
    170e:	       clr.l -(sp)
    1710:	       pea -50(a5)
    1714:	       pea 4 <_start+0x4>
    1718:	       pea 58 <_start+0x58>
    171c:	       jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
}
    1722:	       lea 20(sp),sp
}
    1726:	       movea.l -60(a5),a2
    172a:	       unlk a5
    172c:	       rts

0000172e <sup_waitVBL>:
void sup_waitVBL() {
    172e:	             subq.l #8,sp
    1730:	             move.l a5,-(sp)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
    1732:	             move.w f0ff60 <amiga.c.1a16882c+0xf0606d>,d1
    1738:	             cmpi.w #20153,d1
    173c:	      ,----- beq.s 17bc <sup_waitVBL+0x8e>
    173e:	      |      cmpi.w #-24562,d1
    1742:	      +----- beq.s 17bc <sup_waitVBL+0x8e>
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    1744:	,-----|----> move.l dff004 <amiga.c.1a16882c+0xdf5111>,d0
    174a:	|     |      move.l d0,4(sp)
		vpos&=0x1ff00;
    174e:	|     |      move.l 4(sp),d0
    1752:	|     |      andi.l #130816,d0
    1758:	|     |      move.l d0,4(sp)
		if (vpos!=(301<<8))
    175c:	|     |      move.l 4(sp),d0
    1760:	|     |      cmpi.l #77056,d0
    1766:	+-----|----- beq.s 1744 <sup_waitVBL+0x16>
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    1768:	|  ,--|----> move.l dff004 <amiga.c.1a16882c+0xdf5111>,d0
    176e:	|  |  |      move.l d0,8(sp)
		vpos&=0x1ff00;
    1772:	|  |  |      move.l 8(sp),d0
    1776:	|  |  |      andi.l #130816,d0
    177c:	|  |  |      move.l d0,8(sp)
		if (vpos==(301<<8))
    1780:	|  |  |      move.l 8(sp),d0
    1784:	|  |  |      cmpi.l #77056,d0
    178a:	|  +--|----- bne.s 1768 <sup_waitVBL+0x3a>
    178c:	|  |  |      cmpi.w #20153,d1
    1790:	|  |  |  ,-- beq.s 179e <sup_waitVBL+0x70>
    1792:	|  |  |  |   cmpi.w #-24562,d1
    1796:	|  |  |  +-- beq.s 179e <sup_waitVBL+0x70>
}
    1798:	|  |  |  |   movea.l (sp)+,a5
    179a:	|  |  |  |   addq.l #8,sp
    179c:	|  |  |  |   rts
		UaeLib(88, arg1, arg2, arg3, arg4);
    179e:	|  |  |  '-> clr.l -(sp)
    17a0:	|  |  |      clr.l -(sp)
    17a2:	|  |  |      clr.l -(sp)
    17a4:	|  |  |      pea 5 <_start+0x5>
    17a8:	|  |  |      pea 58 <_start+0x58>
    17ac:	|  |  |      jsr f0ff60 <amiga.c.1a16882c+0xf0606d>
}
    17b2:	|  |  |      lea 20(sp),sp
    17b6:	|  |  |      movea.l (sp)+,a5
    17b8:	|  |  |      addq.l #8,sp
    17ba:	|  |  |      rts
		UaeLib(88, arg1, arg2, arg3, arg4);
    17bc:	|  |  '----> clr.l -(sp)
    17be:	|  |         clr.l -(sp)
    17c0:	|  |         pea 1 <_start+0x1>
    17c4:	|  |         pea 5 <_start+0x5>
    17c8:	|  |         pea 58 <_start+0x58>
    17cc:	|  |         movea.l #15794016,a5
    17d2:	|  |         jsr (a5)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
    17d4:	|  |         move.w (a5),d1
}
    17d6:	|  |         lea 20(sp),sp
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    17da:	|  |         move.l dff004 <amiga.c.1a16882c+0xdf5111>,d0
    17e0:	|  |         move.l d0,4(sp)
		vpos&=0x1ff00;
    17e4:	|  |         move.l 4(sp),d0
    17e8:	|  |         andi.l #130816,d0
    17ee:	|  |         move.l d0,4(sp)
		if (vpos!=(301<<8))
    17f2:	|  |         move.l 4(sp),d0
    17f6:	|  |         cmpi.l #77056,d0
    17fc:	'--|-------- beq.w 1744 <sup_waitVBL+0x16>
    1800:	   '-------- bra.w 1768 <sup_waitVBL+0x3a>

00001804 <__mulsi3>:
	.section .text.__mulsi3,"ax",@progbits
	.type __mulsi3, function
	.globl	__mulsi3
__mulsi3:
	.cfi_startproc
	movew	sp@(4), d0	/* x0 -> d0 */
    1804:	move.w 4(sp),d0
	muluw	sp@(10), d0	/* x0*y1 */
    1808:	mulu.w 10(sp),d0
	movew	sp@(6), d1	/* x1 -> d1 */
    180c:	move.w 6(sp),d1
	muluw	sp@(8), d1	/* x1*y0 */
    1810:	mulu.w 8(sp),d1
	addw	d1, d0
    1814:	add.w d1,d0
	swap	d0
    1816:	swap d0
	clrw	d0
    1818:	clr.w d0
	movew	sp@(6), d1	/* x1 -> d1 */
    181a:	move.w 6(sp),d1
	muluw	sp@(10), d1	/* x1*y1 */
    181e:	mulu.w 10(sp),d1
	addl	d1, d0
    1822:	add.l d1,d0
	rts
    1824:	rts

00001826 <KPutCharX>:
	.type KPutCharX, function
	.globl	KPutCharX

KPutCharX:
	.cfi_startproc
    move.l  a6, -(sp)
    1826:	move.l a6,-(sp)
	.cfi_adjust_cfa_offset 4
    move.l  4.w, a6
    1828:	movea.l 4 <_start+0x4>,a6
    jsr     -0x204(a6)
    182c:	jsr -516(a6)
    move.l (sp)+, a6
    1830:	movea.l (sp)+,a6
	.cfi_adjust_cfa_offset -4
    rts
    1832:	rts

00001834 <PutChar>:
	.type PutChar, function
	.globl	PutChar

PutChar:
	.cfi_startproc
	move.b d0, (a3)+
    1834:	move.b d0,(a3)+
	rts
    1836:	rts
