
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
      6a:	                                                                                                                                     move.l a6,292e <SysBase>
	custom = (struct Custom*)0xdff000;
      70:	                                                                                                                                     move.l #14675968,2926 <custom>

	// We will use the graphics library only to locate and restore the system copper list once we are through.
	GfxBase = (struct GfxBase *)OpenLibrary((CONST_STRPTR)"graphics.library",0);
      7a:	                                                                                                                                     lea 17cb <PutChar+0x109>,a1
      80:	                                                                                                                                     moveq #0,d0
      82:	                                                                                                                                     jsr -552(a6)
      86:	                                                                                                                                     move.l d0,2920 <GfxBase>
	if (!GfxBase)
      8c:	      ,----------------------------------------------------------------------------------------------------------------------------- beq.w 114e <main+0x10f0>
		Exit(0);

	// used for printing
	DOSBase = (struct DosLibrary*)OpenLibrary((CONST_STRPTR)"dos.library", 0);
      90:	      |                                                                                                                              movea.l 292e <SysBase>,a6
      96:	      |                                                                                                                              lea 17dc <PutChar+0x11a>,a1
      9c:	      |                                                                                                                              moveq #0,d0
      9e:	      |                                                                                                                              jsr -552(a6)
      a2:	      |                                                                                                                              move.l d0,292a <DOSBase>
	if (!DOSBase)
      a8:	,-----|----------------------------------------------------------------------------------------------------------------------------- beq.w 105e <main+0x1000>
		Exit(0);

	KPrintF("Hello debugger from Amiga!\n");
      ac:	|  ,--|----------------------------------------------------------------------------------------------------------------------------> pea 17e8 <PutChar+0x126>
      b2:	|  |  |                                                                                                                              jsr 129c <KPrintF>

	Write(Output(), (APTR)"Hello console!\n", 15);
      b8:	|  |  |                                                                                                                              movea.l 292a <DOSBase>,a6
      be:	|  |  |                                                                                                                              jsr -60(a6)
      c2:	|  |  |                                                                                                                              movea.l 292a <DOSBase>,a6
      c8:	|  |  |                                                                                                                              move.l d0,d1
      ca:	|  |  |                                                                                                                              move.l #6148,d2
      d0:	|  |  |                                                                                                                              moveq #15,d3
      d2:	|  |  |                                                                                                                              jsr -48(a6)
	Delay(50);
      d6:	|  |  |                                                                                                                              movea.l 292a <DOSBase>,a6
      dc:	|  |  |                                                                                                                              moveq #50,d1
      de:	|  |  |                                                                                                                              jsr -198(a6)

	warpmode(1);
      e2:	|  |  |                                                                                                                              pea 1 <_start+0x1>
      e6:	|  |  |                                                                                                                              lea 13c6 <warpmode>,a2
      ec:	|  |  |                                                                                                                              jsr (a2)
	// TODO: precalc stuff here

    warpmode(0);
      ee:	|  |  |                                                                                                                              clr.l -(sp)
      f0:	|  |  |                                                                                                                              jsr (a2)
	Forbid();
      f2:	|  |  |                                                                                                                              movea.l 292e <SysBase>,a6
      f8:	|  |  |                                                                                                                              jsr -132(a6)
	SystemADKCON=custom->adkconr;
      fc:	|  |  |                                                                                                                              movea.l 2926 <custom>,a0
     102:	|  |  |                                                                                                                              move.w 16(a0),d0
     106:	|  |  |                                                                                                                              move.w d0,2912 <SystemADKCON>
	SystemInts=custom->intenar;
     10c:	|  |  |                                                                                                                              move.w 28(a0),d0
     110:	|  |  |                                                                                                                              move.w d0,2916 <SystemInts>
	SystemDMA=custom->dmaconr;
     116:	|  |  |                                                                                                                              move.w 2(a0),d0
     11a:	|  |  |                                                                                                                              move.w d0,2914 <SystemDMA>
	ActiView=GfxBase->ActiView; //store current view
     120:	|  |  |                                                                                                                              movea.l 2920 <GfxBase>,a6
     126:	|  |  |                                                                                                                              move.l 34(a6),290e <ActiView>
	LoadView(0);
     12e:	|  |  |                                                                                                                              suba.l a1,a1
     130:	|  |  |                                                                                                                              jsr -222(a6)
	WaitTOF();
     134:	|  |  |                                                                                                                              movea.l 2920 <GfxBase>,a6
     13a:	|  |  |                                                                                                                              jsr -270(a6)
	WaitTOF();
     13e:	|  |  |                                                                                                                              movea.l 2920 <GfxBase>,a6
     144:	|  |  |                                                                                                                              jsr -270(a6)
	sup_waitVBL();
     148:	|  |  |                                                                                                                              jsr 15de <sup_waitVBL>
	sup_waitVBL();
     14e:	|  |  |                                                                                                                              jsr 15de <sup_waitVBL>
	OwnBlitter();
     154:	|  |  |                                                                                                                              movea.l 2920 <GfxBase>,a6
     15a:	|  |  |                                                                                                                              jsr -456(a6)
	WaitBlit();
     15e:	|  |  |                                                                                                                              movea.l 2920 <GfxBase>,a6
     164:	|  |  |                                                                                                                              jsr -228(a6)
	Disable();
     168:	|  |  |                                                                                                                              movea.l 292e <SysBase>,a6
     16e:	|  |  |                                                                                                                              jsr -120(a6)
	custom->intena=0x7fff;//disable all interrupts
     172:	|  |  |                                                                                                                              movea.l 2926 <custom>,a0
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
     1a8:	|  |  |     |                                                                                                                        jsr 15de <sup_waitVBL>
	sup_waitVBL();
     1ae:	|  |  |     |                                                                                                                        jsr 15de <sup_waitVBL>
	if (SysBase->AttnFlags & AFF_68010)
     1b4:	|  |  |     |                                                                                                                        movea.l 292e <SysBase>,a6
     1ba:	|  |  |     |                                                                                                                        btst #0,297(a6)
     1c0:	|  |  |  ,--|----------------------------------------------------------------------------------------------------------------------- beq.w 117a <main+0x111c>
		vbr = (APTR)Supervisor((ULONG (*)())SupervisorGetVBR);
     1c4:	|  |  |  |  |                                                                                                                        move.l #4716,d7
     1ca:	|  |  |  |  |                                                                                                                        exg d7,a5
     1cc:	|  |  |  |  |                                                                                                                        jsr -30(a6)
     1d0:	|  |  |  |  |                                                                                                                        exg d7,a5
	VBR=GetVBR();
     1d2:	|  |  |  |  |                                                                                                                        move.l d0,291c <VBR>
	return *(volatile APTR*)(((UBYTE*)VBR)+0x6c);
     1d8:	|  |  |  |  |                                                                                                                        movea.l 291c <VBR>,a0
     1de:	|  |  |  |  |                                                                                                                        move.l 108(a0),d0
	SystemIrq=GetInterruptHandler(); //store interrupt register
     1e2:	|  |  |  |  |                                                                                                                        move.l d0,2918 <SystemIrq>

	TakeSystem();
	sup_waitVBL();
     1e8:	|  |  |  |  |                                                                                                                        jsr 15de <sup_waitVBL>
	// DEMO
    custom->dmacon = 0x83ff;
     1ee:	|  |  |  |  |                                                                                                                        movea.l 2926 <custom>,a0
     1f4:	|  |  |  |  |                                                                                                                        move.w #-31745,150(a0)
	custom->intena=0xc020;//Enable vblank
     1fa:	|  |  |  |  |                                                                                                                        move.w #-16352,154(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
     200:	|  |  |  |  |                                                                                                                        movea.l 291c <VBR>,a1
     206:	|  |  |  |  |                                                                                                                        move.l #4722,108(a1)
	SetInterruptHandler((APTR)interruptHandler);
	custom->intena = INTF_SETCLR | INTF_INTEN | INTF_VERTB;
     20e:	|  |  |  |  |                                                                                                                        move.w #-16352,154(a0)

	custom->intreq=(1<<INTB_VERTB);//reset vbl req
     214:	|  |  |  |  |                                                                                                                        move.w #32,156(a0)

#include "controlDemo.h"
#include "effect1.h"

void controlDemo() {
    KPrintF("Control Demo started!\n");
     21a:	|  |  |  |  |                                                                                                                        pea 1814 <PutChar+0x152>
     220:	|  |  |  |  |                                                                                                                        jsr 129c <KPrintF>
UWORD eff1_lineCount;

void eff1_run()
{

    KPrintF("Effect001 started!\n");
     226:	|  |  |  |  |                                                                                                                        pea 182b <PutChar+0x169>
     22c:	|  |  |  |  |                                                                                                                        jsr 129c <KPrintF>
    eff1_cleanUp();
}

void eff1_initDisplay()
{
    eff1_screenBuffer = eff1_initScreenBuffer(0x0);
     232:	|  |  |  |  |                                                                                                                        lea 130e <eff1_initScreenBuffer.constprop.0>,a2
     238:	|  |  |  |  |                                                                                                                        jsr (a2)
     23a:	|  |  |  |  |                                                                                                                        move.l d0,2900 <eff1_screenBuffer>
    eff1_dumpyard = eff1_initScreenBuffer(0x0);
     240:	|  |  |  |  |                                                                                                                        jsr (a2)
     242:	|  |  |  |  |                                                                                                                        move.l d0,28fc <eff1_dumpyard>
    eff1_linedrawbuffer[0] = eff1_initScreenBuffer(0x0);
     248:	|  |  |  |  |                                                                                                                        jsr (a2)
     24a:	|  |  |  |  |                                                                                                                        move.l d0,2904 <eff1_linedrawbuffer>
    eff1_linedrawbuffer[1] = eff1_initScreenBuffer(0x0);
     250:	|  |  |  |  |                                                                                                                        jsr (a2)
     252:	|  |  |  |  |                                                                                                                        move.l d0,2908 <eff1_linedrawbuffer+0x4>

    debug_register_bitmap(eff1_screenBuffer, "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     258:	|  |  |  |  |                                                                                                                        pea 183f <PutChar+0x17d>
     25e:	|  |  |  |  |                                                                                                                        move.l 2900 <eff1_screenBuffer>,-(sp)
     264:	|  |  |  |  |                                                                                                                        lea 1530 <debug_register_bitmap.constprop.0>,a2
     26a:	|  |  |  |  |                                                                                                                        jsr (a2)
    debug_register_bitmap(eff1_dumpyard, "dumpyard.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     26c:	|  |  |  |  |                                                                                                                        pea 1851 <PutChar+0x18f>
     272:	|  |  |  |  |                                                                                                                        move.l 28fc <eff1_dumpyard>,-(sp)
     278:	|  |  |  |  |                                                                                                                        jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[0], "linedrawbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     27a:	|  |  |  |  |                                                                                                                        pea 185e <PutChar+0x19c>
     280:	|  |  |  |  |                                                                                                                        move.l 2904 <eff1_linedrawbuffer>,-(sp)
     286:	|  |  |  |  |                                                                                                                        jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[1], "linedrawbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     288:	|  |  |  |  |                                                                                                                        lea 28(sp),sp
     28c:	|  |  |  |  |                                                                                                                        move.l #6258,(sp)
     292:	|  |  |  |  |                                                                                                                        move.l 2908 <eff1_linedrawbuffer+0x4>,-(sp)
     298:	|  |  |  |  |                                                                                                                        jsr (a2)
}

void eff1_setCopper()
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;
    UWORD highword = (ULONG)eff1_screenBuffer >> 16;
     29a:	|  |  |  |  |                                                                                                                        move.l 2900 <eff1_screenBuffer>,d0
     2a0:	|  |  |  |  |                                                                                                                        move.l d0,d1
     2a2:	|  |  |  |  |                                                                                                                        clr.w d1
     2a4:	|  |  |  |  |                                                                                                                        swap d1
     2a6:	|  |  |  |  |                                                                                                                        move.w d1,2040 <eff1_copperList+0x6>
    UWORD lowword = (ULONG)eff1_screenBuffer & 0xffff;
     2ac:	|  |  |  |  |                                                                                                                        move.w d0,2044 <eff1_copperList+0xa>

    eff1_copperList[BPL1PTH_COPPER_OFFSET] = highword;
    eff1_copperList[BPL1PTL_COPPER_OFFSET] = lowword;
    custom->cop1lc = (ULONG)eff1_copperList;
     2b2:	|  |  |  |  |                                                                                                                        move.l #8250,dff080 <amiga.c.1a16882c+0xdf529e>
}
     2bc:	|  |  |  |  |                                                                                                                        addq.l #8,sp
}

void eff1_loop()
{
    sup_waitVBL();
     2be:	|  |  |  |  |  ,-------------------------------------------------------------------------------------------------------------------> jsr 15de <sup_waitVBL>

void eff1_fill()
{
    volatile struct Custom *custom = (struct Custom *)0xdff000;

    WaitBlit();
     2c4:	|  |  |  |  |  |                                                                                                                     movea.l 2920 <GfxBase>,a6
     2ca:	|  |  |  |  |  |                                                                                                                     jsr -228(a6)

    custom->bltafwm = 0xffff;
     2ce:	|  |  |  |  |  |                                                                                                                     move.w #-1,dff044 <amiga.c.1a16882c+0xdf5262>
    custom->bltalwm = 0xffff;
     2d6:	|  |  |  |  |  |                                                                                                                     move.w #-1,dff046 <amiga.c.1a16882c+0xdf5264>
    custom->bltamod = 0;
     2de:	|  |  |  |  |  |                                                                                                                     move.w #0,dff064 <amiga.c.1a16882c+0xdf5282>
    custom->bltdmod = 0;
     2e6:	|  |  |  |  |  |                                                                                                                     move.w #0,dff066 <amiga.c.1a16882c+0xdf5284>
    custom->bltcon0 = 0x9f0;
     2ee:	|  |  |  |  |  |                                                                                                                     move.w #2544,dff040 <amiga.c.1a16882c+0xdf525e>
    custom->bltcon1 = 0xa;
     2f6:	|  |  |  |  |  |                                                                                                                     move.w #10,dff042 <amiga.c.1a16882c+0xdf5260>
    custom->bltapt = (APTR) eff1_linedrawbuffer[0] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     2fe:	|  |  |  |  |  |                                                                                                                     move.l 2904 <eff1_linedrawbuffer>,d0
     304:	|  |  |  |  |  |                                                                                                                     addi.l #10238,d0
     30a:	|  |  |  |  |  |                                                                                                                     move.l d0,dff050 <amiga.c.1a16882c+0xdf526e>
    custom->bltdpt = (APTR) eff1_screenBuffer +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     310:	|  |  |  |  |  |                                                                                                                     move.l 2900 <eff1_screenBuffer>,d0
     316:	|  |  |  |  |  |                                                                                                                     addi.l #10238,d0
     31c:	|  |  |  |  |  |                                                                                                                     move.l d0,dff054 <amiga.c.1a16882c+0xdf5272>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     322:	|  |  |  |  |  |                                                                                                                     move.w #16404,dff058 <amiga.c.1a16882c+0xdf5276>
    eff1_clearstarted = FALSE;
     32a:	|  |  |  |  |  |                                                                                                                     move.w #0,290c <eff1_clearstarted>
    eff1_lineCount = 0;
     332:	|  |  |  |  |  |                                                                                                                     clr.w 28fa <eff1_lineCount>
    UWORD *currentshape = eff1_data;
     338:	|  |  |  |  |  |                                                                                                                     lea 2000 <eff1_data>,a0
    while (currentshape[0] != EFF1_END)
     33e:	|  |  |  |  |  |                                                        ,----------------------------------------------------------> move.w (a0),d0
     340:	|  |  |  |  |  |                                                        |                                                            cmpi.w #323,d0
     344:	|  |  |  |  |  |                                                        |                                            ,-------------- beq.w 4ac <main+0x44e>
    switch( currentshape[0])
     348:	|  |  |  |  |  |                                                        |                                            |  ,----------> cmpi.w #322,d0
     34c:	|  |  |  |  |  |                                                        |  ,-----------------------------------------|--|----------- beq.w 874 <main+0x816>
     350:	|  |  |  |  |  |                                                        |  |                                         |  |            cmpi.w #324,d0
     354:	|  |  |  |  |  |                                                        |  |  ,--------------------------------------|--|----------- bne.w 86e <main+0x810>
            return eff1_prepareLines(&currentshape[1]);
     358:	|  |  |  |  |  |                                                        |  |  |                                      |  |            lea 2(a0),a2
    while (currentpixel[2] != EFF1_SHAPE_END)
     35c:	|  |  |  |  |  |                                                        |  |  |                                      |  |            move.w 6(a0),d1
     360:	|  |  |  |  |  |                                                        |  |  |                                      |  |            cmpi.w #321,d1
     364:	|  |  |  |  |  |                                                        |  |  |                                      |  |  ,-------- beq.w 49c <main+0x43e>
        UWORD y0 = currentpixel[1];
     368:	|  |  |  |  |  |                                                        |  |  |                                      |  |  |  ,----> move.w 2(a2),d7
        UWORD y1 = currentpixel[3];
     36c:	|  |  |  |  |  |                                                        |  |  |                                      |  |  |  |      move.w 6(a2),d0
        if( eff1_prepareLine(x0,y0,x1,y1, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     370:	|  |  |  |  |  |                                                        |  |  |                                      |  |  |  |      move.l 2908 <eff1_linedrawbuffer+0x4>,d2
    if (y0 == y1)
     376:	|  |  |  |  |  |                                                        |  |  |                                      |  |  |  |      cmp.w d7,d0
     378:	|  |  |  |  |  |                                                        |  |  |           ,--------------------------|--|--|--|----- beq.w 42a <main+0x3cc>
        UWORD x0 = currentpixel[0];
     37c:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |      move.w (a2),d6
        if( eff1_prepareLine(x0,y0,x1,y1, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     37e:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |      move.w 28fa <eff1_lineCount>,d3
     384:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |      moveq #0,d4
     386:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |      move.w d3,d4
    if (y0 > y1)
     388:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |      cmp.w d7,d0
     38a:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |  ,-- bcc.s 390 <main+0x332>
        eff1_swapr(x0, x1);
     38c:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |  |   exg d6,d1
        eff1_swapr(y0, y1);
     38e:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |  |   exg d7,d0
    dmax = x1 - x0;
     390:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |  '-> move.w d1,d5
     392:	|  |  |  |  |  |                                                        |  |  |           |                          |  |  |  |      sub.w d6,d5
    if (dmax < 0)
     394:	|  |  |  |  |  |                                                        |  |  |           |     ,--------------------|--|--|--|----- bmi.w 6fa <main+0x69c>
    dmin = y1 - y0;
     398:	|  |  |  |  |  |                                                        |  |  |           |     |                    |  |  |  |      sub.w d7,d0
    if (dmax >= dmin)
     39a:	|  |  |  |  |  |                                                        |  |  |           |     |                    |  |  |  |      cmp.w d0,d5
     39c:	|  |  |  |  |  |                                                        |  |  |           |  ,--|--------------------|--|--|--|----- blt.w 706 <main+0x6a8>
        if (x0 >= x1)
     3a0:	|  |  |  |  |  |                                                        |  |  |           |  |  |  ,-----------------|--|--|--|----> cmp.w d1,d6
     3a2:	|  |  |  |  |  |                                                        |  |  |     ,-----|--|--|--|-----------------|--|--|--|----- bcs.w 83e <main+0x7e0>
     3a6:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      movea.w #23,a0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     3aa:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      muls.w #40,d7
     3ae:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      move.w d6,d1
     3b0:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      lsr.w #3,d1
     3b2:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      add.w d1,d7
     3b4:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      andi.w #-2,d7
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     3b8:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      andi.w #15,d6
  asm("ror.w %[count],%[val]"
     3bc:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      ror.w #4,d6
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     3be:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      move.w a0,d1
     3c0:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      or.w d6,d1
     3c2:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      movea.w d1,a0
    derr = dmin - dmax;
     3c4:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      add.w d0,d0
     3c6:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      movea.w d0,a1
     3c8:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      suba.w d5,a1
    if (derr < 0)
     3ca:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      clr.w d1
     3cc:	|  |  |  |  |  |                                                        |  |  |     |     |  |  |  |                 |  |  |  |      cmp.w a1,d1
     3ce:	|  |  |  |  |  |                                                        |  |  |  ,--|-----|--|--|--|-----------------|--|--|--|----- bgt.w 73a <main+0x6dc>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     3d2:	|  |  |  |  |  |                                                        |  |  |  |  |  ,--|--|--|--|-----------------|--|--|--|----> move.l d4,d1
     3d4:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      add.l d4,d1
     3d6:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      add.l d4,d1
     3d8:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      add.l d1,d1
     3da:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      add.l d1,d1
     3dc:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      sub.l d4,d1
     3de:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      add.l d1,d1
     3e0:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      ori.w #2890,d6
     3e4:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      lea 2062 <eff1_lineBlits>,a3
     3ea:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.w d6,(0,a3,d1.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     3ee:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.w a0,(2,a3,d1.l)
    currentLine->bltamod = derr - dmax;
     3f2:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      movea.w a1,a4
     3f4:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      suba.w d5,a4
     3f6:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.w a4,(8,a3,d1.l)
    currentLine->bltbmod = dmin;
     3fa:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.w d0,(10,a3,d1.l)
    currentLine->bltsize = (dmax << 6) + 66;
     3fe:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      lsl.w #6,d5
     400:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      addi.w #66,d5
     404:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.w d5,(20,a3,d1.l)
    currentLine->bltapt = derr;
     408:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      movea.w a1,a1
     40a:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.l a1,(4,a3,d1.l)
    currentLine->bltcpt = (APTR) dst + offset;
     40e:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      movea.w d7,a0
     410:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      lea (0,a0,d2.l),a5
     414:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.l a5,(12,a3,d1.l)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     418:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      adda.l 28fc <eff1_dumpyard>,a0
     41e:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.l a0,(16,a3,d1.l)
            eff1_lineCount++;
     422:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      addq.w #1,d3
     424:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.w d3,28fa <eff1_lineCount>
        currentpixel += 2;
     42a:	|  |  |  |  |  |                                                        |  |  |  |  |  |  >--|--|--|-----------------|--|--|--|----> addq.l #4,a2
        if( !eff1_clearstarted && !CHECK_BIT(custom->dmaconr, 14))
     42c:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      move.w 290c <eff1_clearstarted>,d0
     432:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  ,-- bne.s 490 <main+0x432>
     434:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w dff002 <amiga.c.1a16882c+0xdf5220>,d0
     43a:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   btst #14,d0
     43e:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  +-- bne.s 490 <main+0x432>
    WaitBlit();
     440:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   movea.l 2920 <GfxBase>,a6
     446:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   jsr -228(a6)
    custom->bltadat = 0x0000;
     44a:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #0,dff074 <amiga.c.1a16882c+0xdf5292>
    custom->bltafwm = 0xffff;
     452:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #-1,dff044 <amiga.c.1a16882c+0xdf5262>
    custom->bltalwm = 0xffff;
     45a:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #-1,dff046 <amiga.c.1a16882c+0xdf5264>
    custom->bltdmod = 0;
     462:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #0,dff066 <amiga.c.1a16882c+0xdf5284>
    custom->bltcon0 = 0x1f0;
     46a:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #496,dff040 <amiga.c.1a16882c+0xdf525e>
    custom->bltcon1 = 0;
     472:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #0,dff042 <amiga.c.1a16882c+0xdf5260>
    custom->bltdpt = cleartarget;
     47a:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.l d2,dff054 <amiga.c.1a16882c+0xdf5272>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     480:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #16404,dff058 <amiga.c.1a16882c+0xdf5276>
            eff1_clearstarted = TRUE;
     488:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  |   move.w #1,290c <eff1_clearstarted>
    while (currentpixel[2] != EFF1_SHAPE_END)
     490:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |  '-> move.w 4(a2),d1
     494:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  |      cmpi.w #321,d1
     498:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  |  '----- bne.w 368 <main+0x30a>
    currentpixel += 3;
     49c:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |  '-------> lea 6(a2),a0
        if (x0 >= x1)
     4a0:	|  |  |  |  |  |                                                        |  |  |  |  |  |  |  |  |  |                 |  |            move.l a0,d4
    while (currentshape[0] != EFF1_END)
     4a2:	|  |  |  |  |  |  ,-----------------------------------------------------|--|--|--|--|--|--|--|--|--|-----------------|--|----------> move.w (a0),d0
     4a4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                 |  |            cmpi.w #323,d0
     4a8:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                 |  '----------- bne.w 348 <main+0x2ea>
    if( !eff1_clearstarted)
     4ac:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                 '-------------> move.w 290c <eff1_clearstarted>,d0
     4b2:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             ,-- bne.s 514 <main+0x4b6>
        WaitBlit();
     4b4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   movea.l 2920 <GfxBase>,a6
     4ba:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   jsr -228(a6)
    eff1_clearRegion( (UWORD *) eff1_linedrawbuffer[1]);
     4be:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.l 2908 <eff1_linedrawbuffer+0x4>,d2
    WaitBlit();
     4c4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   movea.l 2920 <GfxBase>,a6
     4ca:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   jsr -228(a6)
    custom->bltadat = 0x0000;
     4ce:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #0,dff074 <amiga.c.1a16882c+0xdf5292>
    custom->bltafwm = 0xffff;
     4d6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #-1,dff044 <amiga.c.1a16882c+0xdf5262>
    custom->bltalwm = 0xffff;
     4de:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #-1,dff046 <amiga.c.1a16882c+0xdf5264>
    custom->bltdmod = 0;
     4e6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #0,dff066 <amiga.c.1a16882c+0xdf5284>
    custom->bltcon0 = 0x1f0;
     4ee:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #496,dff040 <amiga.c.1a16882c+0xdf525e>
    custom->bltcon1 = 0;
     4f6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #0,dff042 <amiga.c.1a16882c+0xdf5260>
    custom->bltdpt = cleartarget;
     4fe:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.l d2,dff054 <amiga.c.1a16882c+0xdf5272>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     504:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #16404,dff058 <amiga.c.1a16882c+0xdf5276>
        eff1_clearstarted = TRUE;
     50c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             |   move.w #1,290c <eff1_clearstarted>
    WaitBlit();
     514:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                             '-> movea.l 2920 <GfxBase>,a6
     51a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 jsr -228(a6)
    custom->bltadat = 0x8000;
     51e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 move.w #-32768,dff074 <amiga.c.1a16882c+0xdf5292>
    custom->bltafwm = 0xffff;
     526:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 move.w #-1,dff044 <amiga.c.1a16882c+0xdf5262>
    custom->bltalwm = 0xffff;
     52e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 move.w #-1,dff046 <amiga.c.1a16882c+0xdf5264>
    custom->bltcmod = 40;
     536:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 move.w #40,dff060 <amiga.c.1a16882c+0xdf527e>
    custom->bltdmod = 40;
     53e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 move.w #40,dff066 <amiga.c.1a16882c+0xdf5284>
    for(int i=0; i<eff1_lineCount;i++)
     546:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 tst.w 28fa <eff1_lineCount>
     54c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          ,----- beq.s 5b0 <main+0x552>
     54e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |      lea 2062 <eff1_lineBlits>,a2
     554:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |      moveq #0,d2
    WaitBlit();
     556:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  ,-> movea.l 2920 <GfxBase>,a6
     55c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   jsr -228(a6)
    custom->bltcon0 = currentLine->bltcon0;
     560:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.w (a2),dff040 <amiga.c.1a16882c+0xdf525e>
    custom->bltcon1 = currentLine->bltcon1;
     566:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.w 2(a2),dff042 <amiga.c.1a16882c+0xdf5260>
    custom->bltapt = (void *)currentLine->bltapt;
     56e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.l 4(a2),dff050 <amiga.c.1a16882c+0xdf526e>
    custom->bltbmod = currentLine->bltbmod;
     576:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.w 10(a2),dff062 <amiga.c.1a16882c+0xdf5280>
    custom->bltamod = currentLine->bltamod;
     57e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.w 8(a2),dff064 <amiga.c.1a16882c+0xdf5282>
    custom->bltcpt = currentLine->bltcpt;
     586:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.l 12(a2),dff048 <amiga.c.1a16882c+0xdf5266>
    custom->bltdpt = currentLine->bltdpt;
     58e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.l 16(a2),dff054 <amiga.c.1a16882c+0xdf5272>
    custom->bltsize = currentLine->bltsize;
     596:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.w 20(a2),dff058 <amiga.c.1a16882c+0xdf5276>
    for(int i=0; i<eff1_lineCount;i++)
     59e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   addq.l #1,d2
     5a0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   lea 22(a2),a2
     5a4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   moveq #0,d0
     5a6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   move.w 28fa <eff1_lineCount>,d0
     5ac:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  |   cmp.l d2,d0
     5ae:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          |  '-- bgt.s 556 <main+0x4f8>
}

void eff1_checkScreen()
{
    if (!sup_checkMemory(eff1_screenBuffer))
     5b0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                          '----> movea.l 2900 <eff1_screenBuffer>,a0

BOOL sup_checkMemory( APTR memptr)  {
    memptr -= 8;
    ULONG *memory = memptr;

    if(*memory != 0xDEADBEEF) {
     5b6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                                 cmpi.l #-559038737,-8(a0)
     5be:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                       ,-------- beq.w 79e <main+0x740>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     5c2:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                       |         pea 1886 <PutChar+0x1c4>
     5c8:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                       |         jsr 129c <KPrintF>
     5ce:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |                       |         addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_dumpyard))
     5d0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |           ,-----------|-------> movea.l 28fc <eff1_dumpyard>,a0
     5d6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |           |           |         cmpi.l #-559038737,-8(a0)
     5de:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |           |        ,--|-------- beq.w 7c2 <main+0x764>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     5e2:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |           |        |  |         pea 1886 <PutChar+0x1c4>
     5e8:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |           |        |  |         jsr 129c <KPrintF>
     5ee:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |           |        |  |         addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_linedrawbuffer[0]))
     5f0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |        ,--|--------|--|-------> movea.l 2904 <eff1_linedrawbuffer>,a0
     5f6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |        |  |        |  |         cmpi.l #-559038737,-8(a0)
     5fe:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |        |  |     ,--|--|-------- beq.w 7e6 <main+0x788>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     602:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |        |  |     |  |  |         pea 1886 <PutChar+0x1c4>
     608:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |        |  |     |  |  |         jsr 129c <KPrintF>
     60e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |        |  |     |  |  |         addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_linedrawbuffer[1]))
     610:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |     ,--|--|-----|--|--|-------> movea.l 2908 <eff1_linedrawbuffer+0x4>,a0
     616:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |     |  |  |     |  |  |         cmpi.l #-559038737,-8(a0)
     61e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |     |  |  |  ,--|--|--|-------- beq.w 80a <main+0x7ac>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     622:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |         pea 1886 <PutChar+0x1c4>
     628:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |         jsr 129c <KPrintF>
    eff1_linedrawbuffer[0] = (ULONG *)eff1_linedrawbuffer[1];
     62e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |         movea.l 2908 <eff1_linedrawbuffer+0x4>,a0
    }
}
     634:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |     |  |  |  |  |  |  |         addq.l #4,sp
    ULONG tmp = (ULONG)eff1_linedrawbuffer[0];
     636:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  ,--|--|--|--|--|--|--|-------> move.l 2904 <eff1_linedrawbuffer>,2908 <eff1_linedrawbuffer+0x4>
    eff1_linedrawbuffer[0] = (ULONG *)eff1_linedrawbuffer[1];
     640:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l a0,2904 <eff1_linedrawbuffer>
    UWORD highword = (ULONG)eff1_screenBuffer >> 16;
     646:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l 2900 <eff1_screenBuffer>,d0
     64c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l d0,d1
     64e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         clr.w d1
     650:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         swap d1
     652:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w d1,2040 <eff1_copperList+0x6>
    UWORD lowword = (ULONG)eff1_screenBuffer & 0xffff;
     658:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w d0,2044 <eff1_copperList+0xa>
    custom->cop1lc = (ULONG)eff1_copperList;
     65e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l #8250,dff080 <amiga.c.1a16882c+0xdf529e>
    KPrintF("Effect001 loop!\n");
     668:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         pea 18bf <PutChar+0x1fd>
     66e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         jsr 129c <KPrintF>
}
     674:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         addq.l #4,sp
    sup_waitVBL();
     676:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         jsr 15de <sup_waitVBL>
    WaitBlit();
     67c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         movea.l 2920 <GfxBase>,a6
     682:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         jsr -228(a6)
    custom->bltafwm = 0xffff;
     686:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #-1,dff044 <amiga.c.1a16882c+0xdf5262>
    custom->bltalwm = 0xffff;
     68e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #-1,dff046 <amiga.c.1a16882c+0xdf5264>
    custom->bltamod = 0;
     696:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #0,dff064 <amiga.c.1a16882c+0xdf5282>
    custom->bltdmod = 0;
     69e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #0,dff066 <amiga.c.1a16882c+0xdf5284>
    custom->bltcon0 = 0x9f0;
     6a6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #2544,dff040 <amiga.c.1a16882c+0xdf525e>
    custom->bltcon1 = 0xa;
     6ae:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #10,dff042 <amiga.c.1a16882c+0xdf5260>
    custom->bltapt = (APTR) eff1_linedrawbuffer[0] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     6b6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l 2904 <eff1_linedrawbuffer>,d0
     6bc:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         addi.l #10238,d0
     6c2:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l d0,dff050 <amiga.c.1a16882c+0xdf526e>
    custom->bltdpt = (APTR) eff1_screenBuffer +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     6c8:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l 2900 <eff1_screenBuffer>,d0
     6ce:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         addi.l #10238,d0
     6d4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.l d0,dff054 <amiga.c.1a16882c+0xdf5272>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     6da:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #16404,dff058 <amiga.c.1a16882c+0xdf5276>
    eff1_clearstarted = FALSE;
     6e2:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         move.w #0,290c <eff1_clearstarted>
    eff1_lineCount = 0;
     6ea:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         clr.w 28fa <eff1_lineCount>
    UWORD *currentshape = eff1_data;
     6f0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |         lea 2000 <eff1_data>,a0
     6f6:	|  |  |  |  |  |  |                                                     +--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-------- bra.w 33e <main+0x2e0>
        dmax = -dmax;
     6fa:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |  '--|--|--|--|--|--|--|--|--|-------> move.w d6,d5
     6fc:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |         sub.w d1,d5
    dmin = y1 - y0;
     6fe:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |         sub.w d7,d0
    if (dmax >= dmin)
     700:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |     |  |  |  |  |  |  |  |  |         cmp.w d0,d5
     702:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  |     '--|--|--|--|--|--|--|--|-------- bge.w 3a0 <main+0x342>
        if (x0 >= x1)
     706:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |  '--------|--|--|--|--|--|--|--|-------> cmp.w d1,d6
     708:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  ,----- bcc.w 834 <main+0x7d6>
     70c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |      movea.w #3,a0
        eff1_swapr(dmax, dmin);
     710:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |      exg d5,d0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     712:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  ,-> muls.w #40,d7
     716:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w d6,d1
     718:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   lsr.w #3,d1
     71a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   add.w d1,d7
     71c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   andi.w #-2,d7
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     720:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   andi.w #15,d6
  asm("ror.w %[count],%[val]"
     724:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   ror.w #4,d6
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     726:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w a0,d1
     728:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   or.w d6,d1
     72a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   movea.w d1,a0
    derr = dmin - dmax;
     72c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   add.w d0,d0
     72e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   movea.w d0,a1
     730:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   suba.w d5,a1
    if (derr < 0)
     732:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   clr.w d1
     734:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   cmp.w a1,d1
     736:	|  |  |  |  |  |  |                                                     |  |  |  |  |  +--|-----------|--|--|--|--|--|--|--|--|--|-- ble.w 3d2 <main+0x374>
        currentLine->bltcon1 |= SIGNFLAG;
     73a:	|  |  |  |  |  |  |                                                     |  |  |  >--|--|--|-----------|--|--|--|--|--|--|--|--|--|-> move.w a0,d1
     73c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   ori.w #64,d1
     740:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   movea.w d1,a0
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     742:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.l d4,d1
     744:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   add.l d4,d1
     746:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   add.l d4,d1
     748:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   add.l d1,d1
     74a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   add.l d1,d1
     74c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   sub.l d4,d1
     74e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   add.l d1,d1
     750:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   ori.w #2890,d6
     754:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   lea 2062 <eff1_lineBlits>,a3
     75a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w d6,(0,a3,d1.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     75e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w a0,(2,a3,d1.l)
    currentLine->bltamod = derr - dmax;
     762:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   movea.w a1,a4
     764:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   suba.w d5,a4
     766:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w a4,(8,a3,d1.l)
    currentLine->bltbmod = dmin;
     76a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w d0,(10,a3,d1.l)
    currentLine->bltsize = (dmax << 6) + 66;
     76e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   lsl.w #6,d5
     770:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   addi.w #66,d5
     774:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w d5,(20,a3,d1.l)
    currentLine->bltapt = derr;
     778:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   movea.w a1,a1
     77a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.l a1,(4,a3,d1.l)
    currentLine->bltcpt = (APTR) dst + offset;
     77e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   movea.w d7,a0
     780:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   lea (0,a0,d2.l),a5
     784:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.l a5,(12,a3,d1.l)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     788:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   adda.l 28fc <eff1_dumpyard>,a0
     78e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.l a0,(16,a3,d1.l)
            eff1_lineCount++;
     792:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   addq.w #1,d3
     794:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |   move.w d3,28fa <eff1_lineCount>
     79a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |  '-----------|--|--|--|--|--|--|--|--|--|-- bra.w 42a <main+0x3cc>
        return FALSE;
    }
    ULONG length = memory[1];
    memory += length/4 + 2;
     79e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  |  |  |  |  '--|--|-> moveq #-4,d0
     7a0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  |  |  |  |     |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     7a4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  |  |  |  |     |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     7ac:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  +--|--|--|-----|--|-- beq.w 5d0 <main+0x572>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     7b0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  |  |  |  |     |  |   pea 1886 <PutChar+0x1c4>
     7b6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  |  |  |  |     |  |   jsr 129c <KPrintF>
     7bc:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  |  |  |  |     |  |   addq.l #4,sp
     7be:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |  '--|--|--|-----|--|-- bra.w 5d0 <main+0x572>
    memory += length/4 + 2;
     7c2:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |     |  |  '-----|--|-> moveq #-4,d0
     7c4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |     |  |        |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     7c8:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |     |  |        |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     7d0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  +-----|--|--------|--|-- beq.w 5f0 <main+0x592>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     7d4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |     |  |        |  |   pea 1886 <PutChar+0x1c4>
     7da:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |     |  |        |  |   jsr 129c <KPrintF>
     7e0:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  |     |  |        |  |   addq.l #4,sp
     7e2:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |  '-----|--|--------|--|-- bra.w 5f0 <main+0x592>
    memory += length/4 + 2;
     7e6:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |        |  '--------|--|-> moveq #-4,d0
     7e8:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |        |           |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     7ec:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |        |           |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     7f4:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  +--------|-----------|--|-- beq.w 610 <main+0x5b2>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     7f8:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |        |           |  |   pea 1886 <PutChar+0x1c4>
     7fe:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |        |           |  |   jsr 129c <KPrintF>
     804:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  |        |           |  |   addq.l #4,sp
     806:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |  '--------|-----------|--|-- bra.w 610 <main+0x5b2>
    memory += length/4 + 2;
     80a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |           '-----------|--|-> moveq #-4,d0
     80c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |                       |  |   and.l -4(a0),d0
    if(*memory != 0xBEEFDEAD) {
     810:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |                       |  |   cmpi.l #-1091576147,(0,a0,d0.l)
     818:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              +-----------------------|--|-- beq.w 636 <main+0x5d8>
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     81c:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |                       |  |   pea 1886 <PutChar+0x1c4>
     822:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |                       |  |   jsr 129c <KPrintF>
    eff1_linedrawbuffer[0] = (ULONG *)eff1_linedrawbuffer[1];
     828:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |                       |  |   movea.l 2908 <eff1_linedrawbuffer+0x4>,a0
}
     82e:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              |                       |  |   addq.l #4,sp
     830:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |              '-----------------------|--|-- bra.w 636 <main+0x5d8>
     834:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |                                      '--|-> movea.w #11,a0
        eff1_swapr(dmax, dmin);
     838:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |                                         |   exg d5,d0
     83a:	|  |  |  |  |  |  |                                                     |  |  |  |  |  |                                         '-- bra.w 712 <main+0x6b4>
     83e:	|  |  |  |  |  |  |                                                     |  |  |  |  '--|-------------------------------------------> movea.w #19,a0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     842:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             muls.w #40,d7
     846:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             move.w d6,d1
     848:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             lsr.w #3,d1
     84a:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             add.w d1,d7
     84c:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             andi.w #-2,d7
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     850:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             andi.w #15,d6
  asm("ror.w %[count],%[val]"
     854:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             ror.w #4,d6
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     856:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             move.w a0,d1
     858:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             or.w d6,d1
     85a:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             movea.w d1,a0
    derr = dmin - dmax;
     85c:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             add.w d0,d0
     85e:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             movea.w d0,a1
     860:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             suba.w d5,a1
    if (derr < 0)
     862:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             clr.w d1
     864:	|  |  |  |  |  |  |                                                     |  |  |  |     |                                             cmp.w a1,d1
     866:	|  |  |  |  |  |  |                                                     |  |  |  |     '-------------------------------------------- ble.w 3d2 <main+0x374>
     86a:	|  |  |  |  |  |  |                                                     |  |  |  '-------------------------------------------------- bra.w 73a <main+0x6dc>
    switch( currentshape[0])
     86e:	|  |  |  |  |  |  |                                                     |  |  '----------------------------------------------------> movea.l d4,a0
     870:	|  |  |  |  |  |  |                                                     '--|-------------------------------------------------------- bra.w 33e <main+0x2e0>
            return eff1_prepareQBezier(&currentshape[1]);
     874:	|  |  |  |  |  |  |                                                        '-------------------------------------------------------> lea 2(a0),a2
     878:	|  |  |  |  |  |  |                                                                                                                  move.l a2,52(sp)
    while (currentpixel[2] != EFF1_SHAPE_END)
     87c:	|  |  |  |  |  |  |                                                                                                                  move.w 6(a0),d1
     880:	|  |  |  |  |  |  |                                                                                                                  cmpi.w #321,d1
     884:	|  |  |  |  |  |  |                                                              ,-------------------------------------------------- beq.w cd0 <main+0xc72>
        LONG ax = currentpixel[0] << 8;
     888:	|  |  |  |  |  |  |                                                              |        ,----------------------------------------> movea.l 52(sp),a3
     88c:	|  |  |  |  |  |  |                                                              |        |                                          moveq #0,d0
     88e:	|  |  |  |  |  |  |                                                              |        |                                          move.w (a3),d0
     890:	|  |  |  |  |  |  |                                                              |        |                                          lsl.l #8,d0
        LONG ay = currentpixel[1] << 8;
     892:	|  |  |  |  |  |  |                                                              |        |                                          moveq #0,d2
     894:	|  |  |  |  |  |  |                                                              |        |                                          move.w 2(a3),d2
     898:	|  |  |  |  |  |  |                                                              |        |                                          lsl.l #8,d2
        LONG bx = currentpixel[2] << 8;
     89a:	|  |  |  |  |  |  |                                                              |        |                                          andi.l #65535,d1
     8a0:	|  |  |  |  |  |  |                                                              |        |                                          lsl.l #8,d1
        LONG by = currentpixel[3] << 8;
     8a2:	|  |  |  |  |  |  |                                                              |        |                                          moveq #0,d3
     8a4:	|  |  |  |  |  |  |                                                              |        |                                          move.w 6(a3),d3
     8a8:	|  |  |  |  |  |  |                                                              |        |                                          lsl.l #8,d3
        LONG cx = currentpixel[4] << 8;
     8aa:	|  |  |  |  |  |  |                                                              |        |                                          moveq #0,d4
     8ac:	|  |  |  |  |  |  |                                                              |        |                                          move.w 8(a3),d4
     8b0:	|  |  |  |  |  |  |                                                              |        |                                          lsl.l #8,d4
        LONG Ax = ax - bx - bx + cx;
     8b2:	|  |  |  |  |  |  |                                                              |        |                                          movea.l d0,a0
     8b4:	|  |  |  |  |  |  |                                                              |        |                                          suba.l d1,a0
     8b6:	|  |  |  |  |  |  |                                                              |        |                                          suba.l d1,a0
     8b8:	|  |  |  |  |  |  |                                                              |        |                                          add.l a0,d4
        LONG Bx = bx - ax;
     8ba:	|  |  |  |  |  |  |                                                              |        |                                          sub.l d0,d1
        LONG d1x = ((Bx+Bx)>>2) + (Ax>>4);
     8bc:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #1,d1
     8be:	|  |  |  |  |  |  |                                                              |        |                                          move.l d4,d5
     8c0:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #4,d5
     8c2:	|  |  |  |  |  |  |                                                              |        |                                          add.l d5,d1
        LONG d2x = (Ax+Ax)>>4;
     8c4:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #3,d4
     8c6:	|  |  |  |  |  |  |                                                              |        |                                          movea.l d4,a2
        LONG cy = currentpixel[5] << 8;
     8c8:	|  |  |  |  |  |  |                                                              |        |                                          moveq #0,d4
     8ca:	|  |  |  |  |  |  |                                                              |        |                                          move.w 10(a3),d4
     8ce:	|  |  |  |  |  |  |                                                              |        |                                          lsl.l #8,d4
        LONG Ay = ay - by - by + cy;
     8d0:	|  |  |  |  |  |  |                                                              |        |                                          movea.l d2,a0
     8d2:	|  |  |  |  |  |  |                                                              |        |                                          suba.l d3,a0
     8d4:	|  |  |  |  |  |  |                                                              |        |                                          suba.l d3,a0
     8d6:	|  |  |  |  |  |  |                                                              |        |                                          add.l a0,d4
        LONG By = by - ay;
     8d8:	|  |  |  |  |  |  |                                                              |        |                                          sub.l d2,d3
        LONG d1y = ((By+By)>>2) + (Ay>>4);
     8da:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #1,d3
     8dc:	|  |  |  |  |  |  |                                                              |        |                                          move.l d4,d5
     8de:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #4,d5
     8e0:	|  |  |  |  |  |  |                                                              |        |                                          add.l d5,d3
        LONG d2y = (Ay+Ay)>>4;
     8e2:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #3,d4
     8e4:	|  |  |  |  |  |  |                                                              |        |                                          move.l d4,64(sp)
        for(int i=0;i<4;i++)
     8e8:	|  |  |  |  |  |  |                                                              |        |                                          movea.w 28fa <eff1_lineCount>,a1
            if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     8ee:	|  |  |  |  |  |  |                                                              |        |                                          move.l 2908 <eff1_linedrawbuffer+0x4>,d5
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     8f4:	|  |  |  |  |  |  |                                                              |        |                                          movea.l 28fc <eff1_dumpyard>,a3
            targetxexpanded += d1x;
     8fa:	|  |  |  |  |  |  |                                                              |        |                                          move.l d0,d4
     8fc:	|  |  |  |  |  |  |                                                              |        |                                          add.l d1,d4
     8fe:	|  |  |  |  |  |  |                                                              |        |                                          move.l d4,48(sp)
            d1x += d2x;
     902:	|  |  |  |  |  |  |                                                              |        |                                          add.l a2,d1
     904:	|  |  |  |  |  |  |                                                              |        |                                          move.l d1,60(sp)
            targetyexpanded += d1y;
     908:	|  |  |  |  |  |  |                                                              |        |                                          move.l d2,d7
     90a:	|  |  |  |  |  |  |                                                              |        |                                          add.l d3,d7
     90c:	|  |  |  |  |  |  |                                                              |        |                                          move.l d7,56(sp)
            d1y += d2y;
     910:	|  |  |  |  |  |  |                                                              |        |                                          add.l 64(sp),d3
     914:	|  |  |  |  |  |  |                                                              |        |                                          move.l d3,68(sp)
            UWORD starty = startyexpanded >> 8;
     918:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #8,d2
     91a:	|  |  |  |  |  |  |                                                              |        |                                          movea.l d2,a0
            UWORD targety = targetyexpanded >> 8;
     91c:	|  |  |  |  |  |  |                                                              |        |                                          move.l d7,d6
     91e:	|  |  |  |  |  |  |                                                              |        |                                          asr.l #8,d6
     920:	|  |  |  |  |  |  |                                                              |        |                                          move.w d6,d3
    if (y0 == y1)
     922:	|  |  |  |  |  |  |                                                              |        |                                          cmp.w d2,d6
     924:	|  |  |  |  |  |  |                                                           ,--|--------|----------------------------------------- beq.w 9ce <main+0x970>
            if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     928:	|  |  |  |  |  |  |                                                           |  |        |                                          moveq #0,d1
     92a:	|  |  |  |  |  |  |                                                           |  |        |                                          move.w a1,d1
     92c:	|  |  |  |  |  |  |                                                           |  |        |                                          movea.l d1,a5
            UWORD startx = startxexpanded >> 8;
     92e:	|  |  |  |  |  |  |                                                           |  |        |                                          asr.l #8,d0
     930:	|  |  |  |  |  |  |                                                           |  |        |                                          move.w d0,d1
            UWORD targetx = targetxexpanded >> 8;
     932:	|  |  |  |  |  |  |                                                           |  |        |                                          asr.l #8,d4
     934:	|  |  |  |  |  |  |                                                           |  |        |                                          move.w d4,d7
    if (y0 > y1)
     936:	|  |  |  |  |  |  |                                                           |  |        |                                          cmp.w d2,d6
     938:	|  |  |  |  |  |  |                 ,-----------------------------------------|--|--------|----------------------------------------- bcs.w f50 <main+0xef2>
     93c:	|  |  |  |  |  |  |                 |                                         |  |        |                                          movea.w d6,a4
    dmax = x1 - x0;
     93e:	|  |  |  |  |  |  |                 |                                         |  |        |                                          move.w d7,d0
     940:	|  |  |  |  |  |  |                 |                                         |  |        |                                          sub.w d1,d0
    if (dmax < 0)
     942:	|  |  |  |  |  |  |           ,-----|-----------------------------------------|--|--------|----------------------------------------- bmi.w cdc <main+0xc7e>
    dmin = y1 - y0;
     946:	|  |  |  |  |  |  |           |  ,--|-----------------------------------------|--|--------|----------------------------------------> movea.w a4,a0
     948:	|  |  |  |  |  |  |           |  |  |                                         |  |        |                                          suba.w d2,a0
     94a:	|  |  |  |  |  |  |           |  |  |                                         |  |        |                                          movea.w a0,a4
    if (dmax >= dmin)
     94c:	|  |  |  |  |  |  |           |  |  |                                         |  |        |                                          cmp.w a0,d0
     94e:	|  |  |  |  |  |  |           |  |  |                                         |  |        |           ,----------------------------- blt.w cec <main+0xc8e>
        if (x0 >= x1)
     952:	|  |  |  |  |  |  |           |  |  |                                         |  |        |           |  ,-------------------------> cmp.w d7,d1
     954:	|  |  |  |  |  |  |     ,-----|--|--|-----------------------------------------|--|--------|-----------|--|-------------------------- bcs.w fc8 <main+0xf6a>
     958:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           moveq #23,d7
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     95a:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           move.w d1,d4
     95c:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           lsr.w #3,d4
     95e:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           muls.w #40,d2
     962:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           add.w d4,d2
     964:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     968:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           andi.w #15,d1
  asm("ror.w %[count],%[val]"
     96c:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     96e:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           or.w d1,d7
    derr = dmin - dmax;
     970:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           adda.w a4,a4
     972:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           movea.w a4,a6
     974:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           suba.w d0,a6
    if (derr < 0)
     976:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           clr.w d4
     978:	|  |  |  |  |  |  |     |     |  |  |                                         |  |        |           |  |                           cmp.w a6,d4
     97a:	|  |  |  |  |  |  |  ,--|-----|--|--|-----------------------------------------|--|--------|-----------|--|-------------------------- bgt.w d1c <main+0xcbe>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     97e:	|  |  |  |  |  |  |  |  |  ,--|--|--|-----------------------------------------|--|--------|-----------|--|-------------------------> lea (0,a5,a5.l),a0
     982:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           adda.l a5,a0
     984:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           adda.l a0,a0
     986:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           adda.l a0,a0
     988:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           suba.l a5,a0
     98a:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           adda.l a0,a0
     98c:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           ori.w #2890,d1
     990:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           lea 2062 <eff1_lineBlits>,a5
     996:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     99a:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           adda.l a5,a0
     99c:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.w d7,2(a0)
    currentLine->bltamod = derr - dmax;
     9a0:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.w a6,d1
     9a2:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           sub.w d0,d1
     9a4:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     9a8:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     9ac:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           lsl.w #6,d0
     9ae:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           addi.w #66,d0
     9b2:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.w d0,20(a0)
    currentLine->bltapt = derr;
     9b6:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           movea.w a6,a6
     9b8:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     9bc:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           movea.w d2,a4
     9be:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           lea (0,a4,d5.l),a5
     9c2:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     9c6:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           adda.l a3,a4
     9c8:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l a4,16(a0)
                eff1_lineCount++;
     9cc:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           addq.w #1,a1
            targetxexpanded += d1x;
     9ce:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         >--|--------|-----------|--|-------------------------> move.l 60(sp),d0
     9d2:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           add.l 48(sp),d0
     9d6:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l d0,44(sp)
            d1x += d2x;
     9da:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l 60(sp),d1
     9de:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           add.l a2,d1
     9e0:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l d1,60(sp)
            targetyexpanded += d1y;
     9e4:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l 56(sp),d2
     9e8:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           add.l 68(sp),d2
     9ec:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l d2,56(sp)
            d1y += d2y;
     9f0:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l 64(sp),d4
     9f4:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           add.l 68(sp),d4
     9f8:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.l d4,68(sp)
            UWORD targety = targetyexpanded >> 8;
     9fc:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           asr.l #8,d2
     9fe:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           movea.l d2,a4
     a00:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           move.w d2,d7
    if (y0 == y1)
     a02:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |           |  |                           cmp.w d2,d3
     a04:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  ,--------|--|-------------------------- beq.w ab4 <main+0xa56>
     a08:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           move.l d0,d2
            if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     a0a:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           moveq #0,d0
     a0c:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           move.w a1,d0
     a0e:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           movea.l d0,a5
            UWORD startx = startxexpanded >> 8;
     a10:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           move.l 48(sp),d0
     a14:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           asr.l #8,d0
     a16:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           move.w d0,d1
            UWORD targetx = targetxexpanded >> 8;
     a18:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           asr.l #8,d2
     a1a:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           move.w d2,d4
    if (y0 > y1)
     a1c:	|  |  |  |  |  |  |  |  |  |  |  |  |                                         |  |        |  |        |  |                           cmp.w a4,d3
     a1e:	|  |  |  |  |  |  |  |  |  |  |  |  |                 ,-----------------------|--|--------|--|--------|--|-------------------------- bhi.w f6a <main+0xf0c>
     a22:	|  |  |  |  |  |  |  |  |  |  |  |  |                 |                       |  |        |  |        |  |                           move.w a4,d6
    dmax = x1 - x0;
     a24:	|  |  |  |  |  |  |  |  |  |  |  |  |                 |                       |  |        |  |        |  |                           move.w d4,d0
     a26:	|  |  |  |  |  |  |  |  |  |  |  |  |                 |                       |  |        |  |        |  |                           sub.w d1,d0
    if (dmax < 0)
     a28:	|  |  |  |  |  |  |  |  |  |  |  |  |  ,--------------|-----------------------|--|--------|--|--------|--|-------------------------- bmi.w d74 <main+0xd16>
    dmin = y1 - y0;
     a2c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |        ,-----|-----------------------|--|--------|--|--------|--|-------------------------> movea.w d6,a0
     a2e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |        |     |                       |  |        |  |        |  |                           suba.w d3,a0
     a30:	|  |  |  |  |  |  |  |  |  |  |  |  |  |        |     |                       |  |        |  |        |  |                           move.w a0,d6
    if (dmax >= dmin)
     a32:	|  |  |  |  |  |  |  |  |  |  |  |  |  |        |     |                       |  |        |  |        |  |                           cmp.w a0,d0
     a34:	|  |  |  |  |  |  |  |  |  |  |  |  |  |        |     |                       |  |        |  |        |  |        ,----------------- blt.w d84 <main+0xd26>
        if (x0 >= x1)
     a38:	|  |  |  |  |  |  |  |  |  |  |  |  |  |        |     |                       |  |        |  |        |  |        |  ,-------------> cmp.w d4,d1
     a3a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     ,--|-----|-----------------------|--|--------|--|--------|--|--------|--|-------------- bcs.w f92 <main+0xf34>
     a3e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               moveq #23,d4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     a40:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               move.w d1,d2
     a42:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               lsr.w #3,d2
     a44:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               muls.w #40,d3
     a48:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               add.w d2,d3
     a4a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     a4e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               andi.w #15,d1
  asm("ror.w %[count],%[val]"
     a52:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     a54:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               or.w d1,d4
    derr = dmin - dmax;
     a56:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               add.w d6,d6
     a58:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               movea.w d6,a6
     a5a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               suba.w d0,a6
    if (derr < 0)
     a5c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               clr.w d2
     a5e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |                       |  |        |  |        |  |        |  |               cmp.w a6,d2
     a60:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|--|-----|-----------------------|--|--------|--|--------|--|--------|--|-------------- bgt.w db4 <main+0xd56>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     a64:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|-----------------------|--|--------|--|--------|--|--------|--|-------------> lea (0,a5,a5.l),a0
     a68:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               adda.l a5,a0
     a6a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               adda.l a0,a0
     a6c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               adda.l a0,a0
     a6e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               suba.l a5,a0
     a70:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               adda.l a0,a0
     a72:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               ori.w #2890,d1
     a76:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               lea 2062 <eff1_lineBlits>,a5
     a7c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     a80:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               adda.l a5,a0
     a82:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.w d4,2(a0)
    currentLine->bltamod = derr - dmax;
     a86:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.w a6,d1
     a88:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               sub.w d0,d1
     a8a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     a8e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.w d6,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     a92:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               lsl.w #6,d0
     a94:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               addi.w #66,d0
     a98:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.w d0,20(a0)
    currentLine->bltapt = derr;
     a9c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               movea.w a6,a6
     a9e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     aa2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               movea.w d3,a5
     aa4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               lea (0,a5,d5.l),a6
     aa8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l a6,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     aac:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               adda.l a3,a5
     aae:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l a5,16(a0)
                eff1_lineCount++;
     ab2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               addq.w #1,a1
            targetxexpanded += d1x;
     ab4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  >--------|--|--------|--|-------------> move.l 60(sp),d4
     ab8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               add.l 44(sp),d4
            targetyexpanded += d1y;
     abc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l 68(sp),d0
     ac0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               add.l 56(sp),d0
     ac4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l d0,56(sp)
            d1y += d2y;
     ac8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l 64(sp),d1
     acc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               add.l 68(sp),d1
     ad0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l d1,64(sp)
            UWORD targety = targetyexpanded >> 8;
     ad4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.l d0,d6
     ad6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               asr.l #8,d6
     ad8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               move.w d6,d3
    if (y0 == y1)
     ada:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |        |  |        |  |               cmp.w d6,d7
     adc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  ,-----|--|--------|--|-------------- beq.w b94 <main+0xb36>
            if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     ae0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               moveq #0,d2
     ae2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               move.w a1,d2
     ae4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               movea.l d2,a5
            UWORD startx = startxexpanded >> 8;
     ae6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               move.l 44(sp),d0
     aea:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               asr.l #8,d0
     aec:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               move.w d0,d2
            UWORD targetx = targetxexpanded >> 8;
     aee:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               move.l d4,d1
     af0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               asr.l #8,d1
     af2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               movea.w d1,a0
    if (y0 > y1)
     af4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |        |  |  |     |  |        |  |               cmp.w d6,d7
     af6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |     ,--|--|--|-----|--|--------|--|-------------- bhi.w f3a <main+0xedc>
     afa:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |     |  |  |  |     |  |        |  |               move.w d6,d0
    dmax = x1 - x0;
     afc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |     |  |  |  |     |  |        |  |               move.w a0,d1
     afe:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                       |  |     |  |  |  |     |  |        |  |               sub.w d2,d1
    if (dmax < 0)
     b00:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                    ,--|--|-----|--|--|--|-----|--|--------|--|-------------- bmi.w e0c <main+0xdae>
    dmin = y1 - y0;
     b04:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                    |  |  |  ,--|--|--|--|-----|--|--------|--|-------------> sub.w d7,d0
     b06:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                    |  |  |  |  |  |  |  |     |  |        |  |               movea.w d0,a4
    if (dmax >= dmin)
     b08:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                    |  |  |  |  |  |  |  |     |  |        |  |               cmp.w d0,d1
     b0a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                    |  |  |  |  |  |  |  |     |  |        |  |  ,----------- blt.w e1a <main+0xdbc>
        if (x0 >= x1)
     b0e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |                    |  |  |  |  |  |  |  |     |  |        |  |  |  ,-------> cmp.w a0,d2
     b10:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     ,--------------|--|--|--|--|--|--|--|-----|--|--------|--|--|--|-------- bcs.w 1004 <main+0xfa6>
     b14:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         movea.w #23,a0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     b18:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w d2,d0
     b1a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         lsr.w #3,d0
     b1c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         muls.w #40,d7
     b20:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         add.w d0,d7
     b22:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         andi.w #-2,d7
     b26:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w d7,68(sp)
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     b2a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         andi.w #15,d2
  asm("ror.w %[count],%[val]"
     b2e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     b30:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w a0,d0
     b32:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         or.w d2,d0
    derr = dmin - dmax;
     b34:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         adda.w a4,a4
     b36:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         movea.w a4,a6
     b38:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         suba.w d1,a6
    if (derr < 0)
     b3a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         clr.w d7
     b3c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |              |  |  |  |  |  |  |  |     |  |        |  |  |  |         cmp.w a6,d7
     b3e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|--------------|--|--|--|--|--|--|--|-----|--|--------|--|--|--|-------- bgt.w e52 <main+0xdf4>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     b42:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,-----------|--|--|--|--|--|--|--|-----|--|--------|--|--|--|-------> lea (0,a5,a5.l),a0
     b46:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         adda.l a5,a0
     b48:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         adda.l a0,a0
     b4a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         adda.l a0,a0
     b4c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         suba.l a5,a0
     b4e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         adda.l a0,a0
     b50:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         ori.w #2890,d2
     b54:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         lea 2062 <eff1_lineBlits>,a5
     b5a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w d2,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     b5e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         adda.l a5,a0
     b60:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w d0,2(a0)
    currentLine->bltamod = derr - dmax;
     b64:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w a6,d0
     b66:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         sub.w d1,d0
     b68:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w d0,8(a0)
    currentLine->bltbmod = dmin;
     b6c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     b70:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         lsl.w #6,d1
     b72:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         addi.w #66,d1
     b76:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w d1,20(a0)
    currentLine->bltapt = derr;
     b7a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         movea.w a6,a6
     b7c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     b80:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         movea.w 68(sp),a4
     b84:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         lea (0,a4,d5.l),a5
     b88:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     b8c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         adda.l a3,a4
     b8e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.l a4,16(a0)
                eff1_lineCount++;
     b92:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         addq.w #1,a1
            targetyexpanded += d1y;
     b94:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  >-----|--|--------|--|--|--|-------> move.l 64(sp),d7
     b98:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         add.l 56(sp),d7
            UWORD targety = targetyexpanded >> 8;
     b9c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         asr.l #8,d7
     b9e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         move.w d7,d0
    if (y0 == y1)
     ba0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |     |  |        |  |  |  |         cmp.w d7,d3
     ba2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  ,--|--|--------|--|--|--|-------- beq.w c52 <main+0xbf4>
            if(eff1_prepareLine(startx, starty, targetx, targety, (UWORD *) eff1_linedrawbuffer[1], &eff1_lineBlits[eff1_lineCount]))
     ba6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         moveq #0,d1
     ba8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         move.w a1,d1
            UWORD startx = startxexpanded >> 8;
     baa:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         move.l d4,d2
     bac:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         asr.l #8,d2
            d1x += d2x;
     bae:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         adda.l 60(sp),a2
            targetxexpanded += d1x;
     bb2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         add.l a2,d4
            UWORD targetx = targetxexpanded >> 8;
     bb4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         asr.l #8,d4
     bb6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         movea.w d4,a2
    if (y0 > y1)
     bb8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         cmp.w d7,d3
     bba:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     ,-- bls.s bca <main+0xb6c>
        eff1_swapr(x0, x1);
     bbc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     |   move.w d2,d0
     bbe:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     |   exg d0,d4
     bc0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     |   move.w d0,d2
     bc2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     |   movea.w d4,a2
        eff1_swapr(y0, y1);
     bc4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     |   exg d6,d7
     bc6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     |   move.w d6,d3
     bc8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     |   move.w d7,d0
    dmax = x1 - x0;
     bca:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |     '-> move.w a2,d4
     bcc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |        |  |  |  |         sub.w d2,d4
    if (dmax < 0)
     bce:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |     ,--|--|--|--|-------- bmi.w eac <main+0xe4e>
    dmin = y1 - y0;
     bd2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |         sub.w d3,d0
    if (dmax >= dmin)
     bd4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |     |  |  |  |  |         cmp.w d0,d4
     bd6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  ,--|--|--|--|--|-------- blt.w eb8 <main+0xe5a>
        if (x0 >= x1)
     bda:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |           |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,----> cmp.w a2,d2
     bdc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     ,-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bcs.w 1036 <main+0xfd8>
     be0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      moveq #23,d6
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     be2:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d3
     be6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d2,d7
     be8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d7
     bea:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.w d7,d3
     bec:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     bf0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d2
  asm("ror.w %[count],%[val]"
     bf4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     bf6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      or.w d2,d6
    derr = dmin - dmax;
     bf8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d0,a0
     bfa:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.w d0,a0
     bfc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a0,d7
     bfe:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.w d4,d7
    if (derr < 0)
     c00:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|-----|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----- bmi.w ee4 <main+0xe86>
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     c04:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|----> move.l d1,d0
     c06:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d1,d0
     c08:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d1,d0
     c0a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d0,d0
     c0c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d0,d0
     c0e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      sub.l d1,d0
     c10:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      add.l d0,d0
     c12:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d2
     c16:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea 2062 <eff1_lineBlits>,a2
     c1c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d2,(0,a2,d0.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     c20:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d6,(2,a2,d0.l)
    currentLine->bltamod = derr - dmax;
     c24:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d7,a4
     c26:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      suba.w d4,a4
     c28:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a4,(8,a2,d0.l)
    currentLine->bltbmod = dmin;
     c2c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w a0,(10,a2,d0.l)
    currentLine->bltsize = (dmax << 6) + 66;
     c30:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d4
     c32:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d4
     c36:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w d4,(20,a2,d0.l)
    currentLine->bltapt = derr;
     c3a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d7,a5
     c3c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a5,(4,a2,d0.l)
    currentLine->bltcpt = (APTR) dst + offset;
     c40:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.w d3,a0
     c42:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a0,d5.l),a6
     c46:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,(12,a2,d0.l)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     c4a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a3
     c4c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.l a3,(16,a2,d0.l)
                eff1_lineCount++;
     c50:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
        for(int i=0;i<4;i++)
     c52:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  >--|--|--|--|--|--|--|--|--|----> move.w a1,28fa <eff1_lineCount>
        if( !eff1_clearstarted && !CHECK_BIT(custom->dmaconr, 14))
     c58:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w 290c <eff1_clearstarted>,d0
     c5e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  ,-- bne.s cbc <main+0xc5e>
     c60:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w dff002 <amiga.c.1a16882c+0xdf5220>,d0
     c66:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   btst #14,d0
     c6a:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  +-- bne.s cbc <main+0xc5e>
    WaitBlit();
     c6c:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   movea.l 2920 <GfxBase>,a6
     c72:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   jsr -228(a6)
    custom->bltadat = 0x0000;
     c76:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #0,dff074 <amiga.c.1a16882c+0xdf5292>
    custom->bltafwm = 0xffff;
     c7e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #-1,dff044 <amiga.c.1a16882c+0xdf5262>
    custom->bltalwm = 0xffff;
     c86:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #-1,dff046 <amiga.c.1a16882c+0xdf5264>
    custom->bltdmod = 0;
     c8e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #0,dff066 <amiga.c.1a16882c+0xdf5284>
    custom->bltcon0 = 0x1f0;
     c96:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #496,dff040 <amiga.c.1a16882c+0xdf525e>
    custom->bltcon1 = 0;
     c9e:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #0,dff042 <amiga.c.1a16882c+0xdf5260>
    custom->bltdpt = cleartarget;
     ca6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.l d5,dff054 <amiga.c.1a16882c+0xdf5272>
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     cac:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #16404,dff058 <amiga.c.1a16882c+0xdf5276>
            eff1_clearstarted = TRUE;
     cb4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |   move.w #1,290c <eff1_clearstarted>
        currentpixel += 4;
     cbc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  '-> addq.l #8,52(sp)
    while (currentpixel[2] != EFF1_SHAPE_END)
     cc0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      movea.l 52(sp),a2
     cc4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      move.w 4(a2),d1
     cc8:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |      cmpi.w #321,d1
     ccc:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  '--|--|--|--|--|--|--|--|--|--|--|--|----- bne.w 888 <main+0x82a>
    currentpixel += 3;
     cd0:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  '--|--|-----|--|--|--|--|--|--|--|--|--|--|--|----> movea.l 52(sp),a0
     cd4:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      addq.l #6,a0
        if (x0 >= x1)
     cd6:	|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.l a0,d4
     cd8:	|  |  |  |  |  |  '--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|-----|--|--|--|--|--|--|--|--|--|--|--|----- bra.w 4a2 <main+0x444>
        dmax = -dmax;
     cdc:	|  |  |  |  |  |     |  |  |  >--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|-----|--|--|--|--|--|--|--|--|--|--|--|----> move.w d1,d0
     cde:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      sub.w d7,d0
    dmin = y1 - y0;
     ce0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w a4,a0
     ce2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      suba.w d2,a0
     ce4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w a0,a4
    if (dmax >= dmin)
     ce6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a0,d0
     ce8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  '--|--|--|--|--|--|--|----- bge.w 952 <main+0x8f4>
        if (x0 >= x1)
     cec:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  '-----|--|--|--|--|--|--|----> cmp.w d7,d1
     cee:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  ,-----|--|--|--|--|--|--|----- bcc.w ff2 <main+0xf94>
     cf2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |     |  |  |  |  |  |  |      moveq #3,d7
        eff1_swapr(dmax, dmin);
     cf4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |     |  |  |  |  |  |  |      movea.w a0,a4
     cf6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |     |  |  |  |  |  |  |      exg d0,a4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     cf8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  ,--|--|--|--|--|--|--|----> move.w d1,d4
     cfa:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d4
     cfc:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d2
     d00:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      add.w d4,d2
     d02:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     d06:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d1
  asm("ror.w %[count],%[val]"
     d0a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     d0c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      or.w d1,d7
    derr = dmin - dmax;
     d0e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.w a4,a4
     d10:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w a4,a6
     d12:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      suba.w d0,a6
    if (derr < 0)
     d14:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      clr.w d4
     d16:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a6,d4
     d18:	|  |  |  |  |  |     |  |  +--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|-----|--|--|--|--|--|--|--|--|--|--|--|----- ble.w 97e <main+0x920>
        currentLine->bltcon1 |= SIGNFLAG;
     d1c:	|  |  |  |  |  |     >--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|--|-----|--|-----|--|--|--|--|--|--|--|--|--|--|--|----> ori.w #64,d7
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     d20:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,a5.l),a0
     d24:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     d26:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     d28:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     d2a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      suba.l a5,a0
     d2c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     d2e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d1
     d32:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      lea 2062 <eff1_lineBlits>,a5
     d38:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     d3c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     d3e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d7,2(a0)
    currentLine->bltamod = derr - dmax;
     d42:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w a6,d1
     d44:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      sub.w d0,d1
     d46:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     d4a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     d4e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d0
     d50:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d0
     d54:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d0,20(a0)
    currentLine->bltapt = derr;
     d58:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w a6,a6
     d5a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     d5e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w d2,a4
     d60:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a4,d5.l),a5
     d64:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     d68:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a3,a4
     d6a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.l a4,16(a0)
                eff1_lineCount++;
     d6e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |     |  |     |  |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
     d70:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  '-----|--|-----|--|--|--|--|--|--|--|--|--|--|--|----- bra.w 9ce <main+0x970>
        dmax = -dmax;
     d74:	|  |  |  |  |  |     |  |  |  |  |  |  >--|--|--|--|--|--|--|--|--|--|--|--|--------|--|-----|--|--|--|--|--|--|--|--|--|--|--|----> move.w d1,d0
     d76:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      sub.w d4,d0
    dmin = y1 - y0;
     d78:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w d6,a0
     d7a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      suba.w d3,a0
     d7c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w a0,d6
    if (dmax >= dmin)
     d7e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a0,d0
     d80:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  '--|--|--|----- bge.w a38 <main+0x9da>
        if (x0 >= x1)
     d84:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  '-----|--|--|----> cmp.w d4,d1
     d86:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  ,-----|--|--|----- bcc.w f88 <main+0xf2a>
     d8a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |     |  |  |      moveq #3,d4
        eff1_swapr(dmax, dmin);
     d8c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |     |  |  |      move.w a0,d6
     d8e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |     |  |  |      exg d0,d6
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     d90:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  ,--|--|--|----> move.w d1,d2
     d92:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d2
     d94:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d3
     d98:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      add.w d2,d3
     d9a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     d9e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d1
  asm("ror.w %[count],%[val]"
     da2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     da4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      or.w d1,d4
    derr = dmin - dmax;
     da6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      add.w d6,d6
     da8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w d6,a6
     daa:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      suba.w d0,a6
    if (derr < 0)
     dac:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      clr.w d2
     dae:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      cmp.w a6,d2
     db0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  +--|--|--|--|--|--|--|--|--------|--|-----|--|--|--|--|--|--|--|--|--|--|--|----- ble.w a64 <main+0xa06>
        currentLine->bltcon1 |= SIGNFLAG;
     db4:	|  |  |  |  |  |     |  |  |  |  |  |  |  >--|--|--|--|--|--|--|--|--|--|--|--------|--|-----|--|--|--|--|--|--|--|--|--|--|--|----> ori.w #64,d4
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     db8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,a5.l),a0
     dbc:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     dbe:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     dc0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     dc2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      suba.l a5,a0
     dc4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     dc6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d1
     dca:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      lea 2062 <eff1_lineBlits>,a5
     dd0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     dd4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     dd6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d4,2(a0)
    currentLine->bltamod = derr - dmax;
     dda:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w a6,d1
     ddc:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      sub.w d0,d1
     dde:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     de2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d6,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     de6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d0
     de8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d0
     dec:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.w d0,20(a0)
    currentLine->bltapt = derr;
     df0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w a6,a6
     df2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     df6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      movea.w d3,a5
     df8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,d5.l),a6
     dfc:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.l a6,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     e00:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      adda.l a3,a5
     e02:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      move.l a5,16(a0)
                eff1_lineCount++;
     e06:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     |  |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
     e08:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |     '--|--|--|--|--|--|--|--|--|--|--|----- bra.w ab4 <main+0xa56>
        dmax = -dmax;
     e0c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  >--------|--|--------|--|--|--|--|--|--|--|--|--|--|----> move.w d2,d1
     e0e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      sub.w a0,d1
    dmin = y1 - y0;
     e10:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      sub.w d7,d0
     e12:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      movea.w d0,a4
    if (dmax >= dmin)
     e14:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      cmp.w d0,d1
     e16:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  '--|----- bge.w b0e <main+0xab0>
        if (x0 >= x1)
     e1a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  '-----|----> cmp.w a0,d2
     e1c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  ,-----|----- bcc.w fbc <main+0xf5e>
     e20:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |     |      movea.w #3,a0
        eff1_swapr(dmax, dmin);
     e24:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |     |      exg d1,d0
     e26:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |     |      movea.w d0,a4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     e28:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  ,--|----> move.w d2,d0
     e2a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      lsr.w #3,d0
     e2c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      muls.w #40,d7
     e30:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      add.w d0,d7
     e32:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      andi.w #-2,d7
     e36:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w d7,68(sp)
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     e3a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      andi.w #15,d2
  asm("ror.w %[count],%[val]"
     e3e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     e40:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w a0,d0
     e42:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      or.w d2,d0
    derr = dmin - dmax;
     e44:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      adda.w a4,a4
     e46:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      movea.w a4,a6
     e48:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      suba.w d1,a6
    if (derr < 0)
     e4a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      clr.w d7
     e4c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      cmp.w a6,d7
     e4e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  +--|--|--|--|--------|--|--------|--|--|--|--|--|--|--|--|--|--|----- ble.w b42 <main+0xae4>
        currentLine->bltcon1 |= SIGNFLAG;
     e52:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  >--|--|--|--|--|--|--------|--|--------|--|--|--|--|--|--|--|--|--|--|----> ori.w #64,d0
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     e56:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      lea (0,a5,a5.l),a0
     e5a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     e5c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     e5e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     e60:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      suba.l a5,a0
     e62:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      adda.l a0,a0
     e64:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      ori.w #2890,d2
     e68:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      lea 2062 <eff1_lineBlits>,a5
     e6e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w d2,(0,a0,a5.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     e72:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      adda.l a5,a0
     e74:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w d0,2(a0)
    currentLine->bltamod = derr - dmax;
     e78:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w a6,d0
     e7a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      sub.w d1,d0
     e7c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w d0,8(a0)
    currentLine->bltbmod = dmin;
     e80:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w a4,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     e84:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      lsl.w #6,d1
     e86:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      addi.w #66,d1
     e8a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.w d1,20(a0)
    currentLine->bltapt = derr;
     e8e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      movea.w a6,a6
     e90:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.l a6,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     e94:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      movea.w 68(sp),a4
     e98:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      lea (0,a4,d5.l),a5
     e9c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.l a5,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     ea0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      adda.l a3,a4
     ea2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      move.l a4,16(a0)
                eff1_lineCount++;
     ea6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        |  |  |  |  |  |  |  |  |  |  |      addq.w #1,a1
     ea8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |        '--|--|--|--|--|--|--|--|--|--|----- bra.w b94 <main+0xb36>
        dmax = -dmax;
     eac:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |  |  '--|--|--|--|--|----> move.w d2,d4
     eae:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |  |     |  |  |  |  |      sub.w a2,d4
    dmin = y1 - y0;
     eb0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |  |     |  |  |  |  |      sub.w d3,d0
    if (dmax >= dmin)
     eb2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |  |     |  |  |  |  |      cmp.w d0,d4
     eb4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |  |     |  |  |  |  '----- bge.w bda <main+0xb7c>
        if (x0 >= x1)
     eb8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |  '-----|--|--|--|-------> cmp.w a2,d2
     eba:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  ,----- bcc.w ffc <main+0xf9e>
     ebe:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |      moveq #3,d6
        eff1_swapr(dmax, dmin);
     ec0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |      exg d4,d0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     ec2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  ,-> muls.w #40,d3
     ec6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.w d2,d7
     ec8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   lsr.w #3,d7
     eca:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   add.w d7,d3
     ecc:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     ed0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   andi.w #15,d2
  asm("ror.w %[count],%[val]"
     ed4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     ed6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   or.w d2,d6
    derr = dmin - dmax;
     ed8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   movea.w d0,a0
     eda:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   adda.w d0,a0
     edc:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.w a0,d7
     ede:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   sub.w d4,d7
    if (derr < 0)
     ee0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  +--|--------|--|-----------|--|--|--------|--|--|--|--|--|-- bpl.w c04 <main+0xba6>
        currentLine->bltcon1 |= SIGNFLAG;
     ee4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  >--|--|--|--------|--|-----------|--|--|--------|--|--|--|--|--|-> ori.w #64,d6
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     ee8:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.l d1,d0
     eea:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   add.l d1,d0
     eec:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   add.l d1,d0
     eee:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   add.l d0,d0
     ef0:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   add.l d0,d0
     ef2:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   sub.l d1,d0
     ef4:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   add.l d0,d0
     ef6:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   ori.w #2890,d2
     efa:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   lea 2062 <eff1_lineBlits>,a2
     f00:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.w d2,(0,a2,d0.l)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     f04:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.w d6,(2,a2,d0.l)
    currentLine->bltamod = derr - dmax;
     f08:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   movea.w d7,a4
     f0a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   suba.w d4,a4
     f0c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.w a4,(8,a2,d0.l)
    currentLine->bltbmod = dmin;
     f10:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.w a0,(10,a2,d0.l)
    currentLine->bltsize = (dmax << 6) + 66;
     f14:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   lsl.w #6,d4
     f16:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   addi.w #66,d4
     f1a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.w d4,(20,a2,d0.l)
    currentLine->bltapt = derr;
     f1e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   movea.w d7,a5
     f20:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.l a5,(4,a2,d0.l)
    currentLine->bltcpt = (APTR) dst + offset;
     f24:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   movea.w d3,a0
     f26:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   lea (0,a0,d5.l),a6
     f2a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.l a6,(12,a2,d0.l)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     f2e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   adda.l a0,a3
     f30:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   move.l a3,(16,a2,d0.l)
                eff1_lineCount++;
     f34:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           |  |  |        |  |  |  |  |  |   addq.w #1,a1
     f36:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  |           '--|--|--------|--|--|--|--|--|-- bra.w c52 <main+0xbf4>
        eff1_swapr(x0, x1);
     f3a:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |  '--------------|--|--------|--|--|--|--|--|-> exg d2,d1
     f3c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |                 |  |        |  |  |  |  |  |   movea.w d1,a0
        eff1_swapr(y0, y1);
     f3e:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |                 |  |        |  |  |  |  |  |   move.w d6,d0
     f40:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |                 |  |        |  |  |  |  |  |   exg d0,a4
     f42:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |                 |  |        |  |  |  |  |  |   move.w a4,d7
    dmax = x1 - x0;
     f44:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |                 |  |        |  |  |  |  |  |   move.w a0,d1
     f46:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        |                 |  |        |  |  |  |  |  |   sub.w d2,d1
    if (dmax < 0)
     f48:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |        '-----------------|--|--------|--|--|--|--|--|-- bpl.w b04 <main+0xaa6>
     f4c:	|  |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  '--------------------------|--|--------|--|--|--|--|--|-- bra.w e0c <main+0xdae>
        eff1_swapr(x0, x1);
     f50:	|  |  |  |  |  |     |  |  |  |  |  '--|--|--|--|--|--|--|--|--|--|--|--|-----------------------------|--|--------|--|--|--|--|--|-> movea.w d4,a4
     f52:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   exg d0,a4
     f54:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w d0,d1
     f56:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w a4,d7
        eff1_swapr(y0, y1);
     f58:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   movea.w d6,a4
     f5a:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   exg a0,a4
     f5c:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w a0,d2
    dmax = x1 - x0;
     f5e:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w d7,d0
     f60:	|  |  |  |  |  |     |  |  |  |  |     |  |  |  |  |  |  |  |  |  |  |  |                             |  |        |  |  |  |  |  |   sub.w d1,d0
    if (dmax < 0)
     f62:	|  |  |  |  |  |     |  |  |  |  '-----|--|--|--|--|--|--|--|--|--|--|--|-----------------------------|--|--------|--|--|--|--|--|-- bpl.w 946 <main+0x8e8>
     f66:	|  |  |  |  |  |     |  |  |  '--------|--|--|--|--|--|--|--|--|--|--|--|-----------------------------|--|--------|--|--|--|--|--|-- bra.w cdc <main+0xc7e>
        eff1_swapr(x0, x1);
     f6a:	|  |  |  |  |  |     |  |  |           |  |  |  |  |  '--|--|--|--|--|--|-----------------------------|--|--------|--|--|--|--|--|-> move.w d0,d4
     f6c:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   movea.w d2,a0
     f6e:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   exg d4,a0
     f70:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w d4,d1
     f72:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w a0,d4
        eff1_swapr(y0, y1);
     f74:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   movea.w a4,a0
     f76:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   exg d6,a0
     f78:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w d6,d3
     f7a:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w a0,d6
    dmax = x1 - x0;
     f7c:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   move.w d4,d0
     f7e:	|  |  |  |  |  |     |  |  |           |  |  |  |  |     |  |  |  |  |  |                             |  |        |  |  |  |  |  |   sub.w d1,d0
    if (dmax < 0)
     f80:	|  |  |  |  |  |     |  |  |           |  |  |  '--|-----|--|--|--|--|--|-----------------------------|--|--------|--|--|--|--|--|-- bpl.w a2c <main+0x9ce>
     f84:	|  |  |  |  |  |     |  |  |           '--|--|-----|-----|--|--|--|--|--|-----------------------------|--|--------|--|--|--|--|--|-- bra.w d74 <main+0xd16>
        if (x0 >= x1)
     f88:	|  |  |  |  |  |     |  |  |              |  |     |     |  |  |  |  |  |                             |  |        '--|--|--|--|--|-> moveq #11,d4
        eff1_swapr(dmax, dmin);
     f8a:	|  |  |  |  |  |     |  |  |              |  |     |     |  |  |  |  |  |                             |  |           |  |  |  |  |   move.w a0,d6
     f8c:	|  |  |  |  |  |     |  |  |              |  |     |     |  |  |  |  |  |                             |  |           |  |  |  |  |   exg d0,d6
     f8e:	|  |  |  |  |  |     |  |  |              |  |     |     |  |  |  |  |  |                             |  |           '--|--|--|--|-- bra.w d90 <main+0xd32>
        if (x0 >= x1)
     f92:	|  |  |  |  |  |     |  |  |              |  '-----|-----|--|--|--|--|--|-----------------------------|--|--------------|--|--|--|-> moveq #19,d4
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     f94:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   move.w d1,d2
     f96:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   lsr.w #3,d2
     f98:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   muls.w #40,d3
     f9c:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   add.w d2,d3
     f9e:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     fa2:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   andi.w #15,d1
  asm("ror.w %[count],%[val]"
     fa6:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     fa8:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   or.w d1,d4
    derr = dmin - dmax;
     faa:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   add.w d6,d6
     fac:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   movea.w d6,a6
     fae:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   suba.w d0,a6
    if (derr < 0)
     fb0:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   clr.w d2
     fb2:	|  |  |  |  |  |     |  |  |              |        |     |  |  |  |  |  |                             |  |              |  |  |  |   cmp.w a6,d2
     fb4:	|  |  |  |  |  |     |  |  |              |        '-----|--|--|--|--|--|-----------------------------|--|--------------|--|--|--|-- ble.w a64 <main+0xa06>
     fb8:	|  |  |  |  |  |     |  |  |              '--------------|--|--|--|--|--|-----------------------------|--|--------------|--|--|--|-- bra.w db4 <main+0xd56>
        if (x0 >= x1)
     fbc:	|  |  |  |  |  |     |  |  |                             |  |  |  |  |  |                             |  |              '--|--|--|-> movea.w #11,a0
        eff1_swapr(dmax, dmin);
     fc0:	|  |  |  |  |  |     |  |  |                             |  |  |  |  |  |                             |  |                 |  |  |   exg d1,d0
     fc2:	|  |  |  |  |  |     |  |  |                             |  |  |  |  |  |                             |  |                 |  |  |   movea.w d0,a4
     fc4:	|  |  |  |  |  |     |  |  |                             |  |  |  |  |  |                             |  |                 '--|--|-- bra.w e28 <main+0xdca>
        if (x0 >= x1)
     fc8:	|  |  |  |  |  |     |  '--|-----------------------------|--|--|--|--|--|-----------------------------|--|--------------------|--|-> moveq #19,d7
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     fca:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   move.w d1,d4
     fcc:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   lsr.w #3,d4
     fce:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   muls.w #40,d2
     fd2:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   add.w d4,d2
     fd4:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   andi.w #-2,d2
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     fd8:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   andi.w #15,d1
  asm("ror.w %[count],%[val]"
     fdc:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   ror.w #4,d1
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     fde:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   or.w d1,d7
    derr = dmin - dmax;
     fe0:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   adda.w a4,a4
     fe2:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   movea.w a4,a6
     fe4:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   suba.w d0,a6
    if (derr < 0)
     fe6:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   clr.w d4
     fe8:	|  |  |  |  |  |     |     |                             |  |  |  |  |  |                             |  |                    |  |   cmp.w a6,d4
     fea:	|  |  |  |  |  |     |     '-----------------------------|--|--|--|--|--|-----------------------------|--|--------------------|--|-- ble.w 97e <main+0x920>
     fee:	|  |  |  |  |  |     '-----------------------------------|--|--|--|--|--|-----------------------------|--|--------------------|--|-- bra.w d1c <main+0xcbe>
        if (x0 >= x1)
     ff2:	|  |  |  |  |  |                                         |  |  |  |  |  |                             '--|--------------------|--|-> moveq #11,d7
        eff1_swapr(dmax, dmin);
     ff4:	|  |  |  |  |  |                                         |  |  |  |  |  |                                |                    |  |   movea.w a0,a4
     ff6:	|  |  |  |  |  |                                         |  |  |  |  |  |                                |                    |  |   exg d0,a4
     ff8:	|  |  |  |  |  |                                         |  |  |  |  |  |                                '--------------------|--|-- bra.w cf8 <main+0xc9a>
     ffc:	|  |  |  |  |  |                                         |  |  |  |  |  |                                                     '--|-> moveq #11,d6
     ffe:	|  |  |  |  |  |                                         |  |  |  |  |  |                                                        |   exg d4,d0
    1000:	|  |  |  |  |  |                                         |  |  |  |  |  |                                                        '-- bra.w ec2 <main+0xe64>
        if (x0 >= x1)
    1004:	|  |  |  |  |  |                                         |  '--|--|--|--|----------------------------------------------------------> movea.w #19,a0
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
    1008:	|  |  |  |  |  |                                         |     |  |  |  |                                                            move.w d2,d0
    100a:	|  |  |  |  |  |                                         |     |  |  |  |                                                            lsr.w #3,d0
    100c:	|  |  |  |  |  |                                         |     |  |  |  |                                                            muls.w #40,d7
    1010:	|  |  |  |  |  |                                         |     |  |  |  |                                                            add.w d0,d7
    1012:	|  |  |  |  |  |                                         |     |  |  |  |                                                            andi.w #-2,d7
    1016:	|  |  |  |  |  |                                         |     |  |  |  |                                                            move.w d7,68(sp)
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    101a:	|  |  |  |  |  |                                         |     |  |  |  |                                                            andi.w #15,d2
  asm("ror.w %[count],%[val]"
    101e:	|  |  |  |  |  |                                         |     |  |  |  |                                                            ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    1020:	|  |  |  |  |  |                                         |     |  |  |  |                                                            move.w a0,d0
    1022:	|  |  |  |  |  |                                         |     |  |  |  |                                                            or.w d2,d0
    derr = dmin - dmax;
    1024:	|  |  |  |  |  |                                         |     |  |  |  |                                                            adda.w a4,a4
    1026:	|  |  |  |  |  |                                         |     |  |  |  |                                                            movea.w a4,a6
    1028:	|  |  |  |  |  |                                         |     |  |  |  |                                                            suba.w d1,a6
    if (derr < 0)
    102a:	|  |  |  |  |  |                                         |     |  |  |  |                                                            clr.w d7
    102c:	|  |  |  |  |  |                                         |     |  |  |  |                                                            cmp.w a6,d7
    102e:	|  |  |  |  |  |                                         |     '--|--|--|----------------------------------------------------------- ble.w b42 <main+0xae4>
    1032:	|  |  |  |  |  |                                         '--------|--|--|----------------------------------------------------------- bra.w e52 <main+0xdf4>
    1036:	|  |  |  |  |  |                                                  |  '--|----------------------------------------------------------> moveq #19,d6
    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
    1038:	|  |  |  |  |  |                                                  |     |                                                            muls.w #40,d3
    103c:	|  |  |  |  |  |                                                  |     |                                                            move.w d2,d7
    103e:	|  |  |  |  |  |                                                  |     |                                                            lsr.w #3,d7
    1040:	|  |  |  |  |  |                                                  |     |                                                            add.w d7,d3
    1042:	|  |  |  |  |  |                                                  |     |                                                            andi.w #-2,d3
    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
    1046:	|  |  |  |  |  |                                                  |     |                                                            andi.w #15,d2
  asm("ror.w %[count],%[val]"
    104a:	|  |  |  |  |  |                                                  |     |                                                            ror.w #4,d2
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
    104c:	|  |  |  |  |  |                                                  |     |                                                            or.w d2,d6
    derr = dmin - dmax;
    104e:	|  |  |  |  |  |                                                  |     |                                                            movea.w d0,a0
    1050:	|  |  |  |  |  |                                                  |     |                                                            adda.w d0,a0
    1052:	|  |  |  |  |  |                                                  |     |                                                            move.w a0,d7
    1054:	|  |  |  |  |  |                                                  |     |                                                            sub.w d4,d7
    if (derr < 0)
    1056:	|  |  |  |  |  |                                                  |     '----------------------------------------------------------- bpl.w c04 <main+0xba6>
    105a:	|  |  |  |  |  |                                                  '----------------------------------------------------------------- bra.w ee4 <main+0xe86>
		Exit(0);
    105e:	>--|--|--|--|--|-------------------------------------------------------------------------------------------------------------------> suba.l a6,a6
    1060:	|  |  |  |  |  |                                                                                                                     moveq #0,d1
    1062:	|  |  |  |  |  |                                                                                                                     jsr -144(a6)
	KPrintF("Hello debugger from Amiga!\n");
    1066:	|  |  |  |  |  |                                                                                                                     pea 17e8 <PutChar+0x126>
    106c:	|  |  |  |  |  |                                                                                                                     jsr 129c <KPrintF>
	Write(Output(), (APTR)"Hello console!\n", 15);
    1072:	|  |  |  |  |  |                                                                                                                     movea.l 292a <DOSBase>,a6
    1078:	|  |  |  |  |  |                                                                                                                     jsr -60(a6)
    107c:	|  |  |  |  |  |                                                                                                                     movea.l 292a <DOSBase>,a6
    1082:	|  |  |  |  |  |                                                                                                                     move.l d0,d1
    1084:	|  |  |  |  |  |                                                                                                                     move.l #6148,d2
    108a:	|  |  |  |  |  |                                                                                                                     moveq #15,d3
    108c:	|  |  |  |  |  |                                                                                                                     jsr -48(a6)
	Delay(50);
    1090:	|  |  |  |  |  |                                                                                                                     movea.l 292a <DOSBase>,a6
    1096:	|  |  |  |  |  |                                                                                                                     moveq #50,d1
    1098:	|  |  |  |  |  |                                                                                                                     jsr -198(a6)
	warpmode(1);
    109c:	|  |  |  |  |  |                                                                                                                     pea 1 <_start+0x1>
    10a0:	|  |  |  |  |  |                                                                                                                     lea 13c6 <warpmode>,a2
    10a6:	|  |  |  |  |  |                                                                                                                     jsr (a2)
    warpmode(0);
    10a8:	|  |  |  |  |  |                                                                                                                     clr.l -(sp)
    10aa:	|  |  |  |  |  |                                                                                                                     jsr (a2)
	Forbid();
    10ac:	|  |  |  |  |  |                                                                                                                     movea.l 292e <SysBase>,a6
    10b2:	|  |  |  |  |  |                                                                                                                     jsr -132(a6)
	SystemADKCON=custom->adkconr;
    10b6:	|  |  |  |  |  |                                                                                                                     movea.l 2926 <custom>,a0
    10bc:	|  |  |  |  |  |                                                                                                                     move.w 16(a0),d0
    10c0:	|  |  |  |  |  |                                                                                                                     move.w d0,2912 <SystemADKCON>
	SystemInts=custom->intenar;
    10c6:	|  |  |  |  |  |                                                                                                                     move.w 28(a0),d0
    10ca:	|  |  |  |  |  |                                                                                                                     move.w d0,2916 <SystemInts>
	SystemDMA=custom->dmaconr;
    10d0:	|  |  |  |  |  |                                                                                                                     move.w 2(a0),d0
    10d4:	|  |  |  |  |  |                                                                                                                     move.w d0,2914 <SystemDMA>
	ActiView=GfxBase->ActiView; //store current view
    10da:	|  |  |  |  |  |                                                                                                                     movea.l 2920 <GfxBase>,a6
    10e0:	|  |  |  |  |  |                                                                                                                     move.l 34(a6),290e <ActiView>
	LoadView(0);
    10e8:	|  |  |  |  |  |                                                                                                                     suba.l a1,a1
    10ea:	|  |  |  |  |  |                                                                                                                     jsr -222(a6)
	WaitTOF();
    10ee:	|  |  |  |  |  |                                                                                                                     movea.l 2920 <GfxBase>,a6
    10f4:	|  |  |  |  |  |                                                                                                                     jsr -270(a6)
	WaitTOF();
    10f8:	|  |  |  |  |  |                                                                                                                     movea.l 2920 <GfxBase>,a6
    10fe:	|  |  |  |  |  |                                                                                                                     jsr -270(a6)
	sup_waitVBL();
    1102:	|  |  |  |  |  |                                                                                                                     jsr 15de <sup_waitVBL>
	sup_waitVBL();
    1108:	|  |  |  |  |  |                                                                                                                     jsr 15de <sup_waitVBL>
	OwnBlitter();
    110e:	|  |  |  |  |  |                                                                                                                     movea.l 2920 <GfxBase>,a6
    1114:	|  |  |  |  |  |                                                                                                                     jsr -456(a6)
	WaitBlit();
    1118:	|  |  |  |  |  |                                                                                                                     movea.l 2920 <GfxBase>,a6
    111e:	|  |  |  |  |  |                                                                                                                     jsr -228(a6)
	Disable();
    1122:	|  |  |  |  |  |                                                                                                                     movea.l 292e <SysBase>,a6
    1128:	|  |  |  |  |  |                                                                                                                     jsr -120(a6)
	custom->intena=0x7fff;//disable all interrupts
    112c:	|  |  |  |  |  |                                                                                                                     movea.l 2926 <custom>,a0
    1132:	|  |  |  |  |  |                                                                                                                     move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
    1138:	|  |  |  |  |  |                                                                                                                     move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
    113e:	|  |  |  |  |  |                                                                                                                     move.w #32767,150(a0)
    1144:	|  |  |  |  |  |                                                                                                                     lea 12(sp),sp
	for(int a=0;a<32;a++)
    1148:	|  |  |  |  |  |                                                                                                                     moveq #0,d1
    114a:	|  |  |  |  '--|-------------------------------------------------------------------------------------------------------------------- bra.w 190 <main+0x132>
		Exit(0);
    114e:	|  |  '--|-----|-------------------------------------------------------------------------------------------------------------------> movea.l 292a <DOSBase>,a6
    1154:	|  |     |     |                                                                                                                     moveq #0,d1
    1156:	|  |     |     |                                                                                                                     jsr -144(a6)
	DOSBase = (struct DosLibrary*)OpenLibrary((CONST_STRPTR)"dos.library", 0);
    115a:	|  |     |     |                                                                                                                     movea.l 292e <SysBase>,a6
    1160:	|  |     |     |                                                                                                                     lea 17dc <PutChar+0x11a>,a1
    1166:	|  |     |     |                                                                                                                     moveq #0,d0
    1168:	|  |     |     |                                                                                                                     jsr -552(a6)
    116c:	|  |     |     |                                                                                                                     move.l d0,292a <DOSBase>
	if (!DOSBase)
    1172:	|  '-----|-----|-------------------------------------------------------------------------------------------------------------------- bne.w ac <main+0x4e>
    1176:	'--------|-----|-------------------------------------------------------------------------------------------------------------------- bra.w 105e <main+0x1000>
	APTR vbr = 0;
    117a:	         '-----|-------------------------------------------------------------------------------------------------------------------> moveq #0,d0
	VBR=GetVBR();
    117c:	               |                                                                                                                     move.l d0,291c <VBR>
	return *(volatile APTR*)(((UBYTE*)VBR)+0x6c);
    1182:	               |                                                                                                                     movea.l 291c <VBR>,a0
    1188:	               |                                                                                                                     move.l 108(a0),d0
	SystemIrq=GetInterruptHandler(); //store interrupt register
    118c:	               |                                                                                                                     move.l d0,2918 <SystemIrq>
	sup_waitVBL();
    1192:	               |                                                                                                                     jsr 15de <sup_waitVBL>
    custom->dmacon = 0x83ff;
    1198:	               |                                                                                                                     movea.l 2926 <custom>,a0
    119e:	               |                                                                                                                     move.w #-31745,150(a0)
	custom->intena=0xc020;//Enable vblank
    11a4:	               |                                                                                                                     move.w #-16352,154(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
    11aa:	               |                                                                                                                     movea.l 291c <VBR>,a1
    11b0:	               |                                                                                                                     move.l #4722,108(a1)
	custom->intena = INTF_SETCLR | INTF_INTEN | INTF_VERTB;
    11b8:	               |                                                                                                                     move.w #-16352,154(a0)
	custom->intreq=(1<<INTB_VERTB);//reset vbl req
    11be:	               |                                                                                                                     move.w #32,156(a0)
    11c4:	               |                                                                                                                     pea 1814 <PutChar+0x152>
    11ca:	               |                                                                                                                     jsr 129c <KPrintF>
    KPrintF("Effect001 started!\n");
    11d0:	               |                                                                                                                     pea 182b <PutChar+0x169>
    11d6:	               |                                                                                                                     jsr 129c <KPrintF>
    eff1_screenBuffer = eff1_initScreenBuffer(0x0);
    11dc:	               |                                                                                                                     lea 130e <eff1_initScreenBuffer.constprop.0>,a2
    11e2:	               |                                                                                                                     jsr (a2)
    11e4:	               |                                                                                                                     move.l d0,2900 <eff1_screenBuffer>
    eff1_dumpyard = eff1_initScreenBuffer(0x0);
    11ea:	               |                                                                                                                     jsr (a2)
    11ec:	               |                                                                                                                     move.l d0,28fc <eff1_dumpyard>
    eff1_linedrawbuffer[0] = eff1_initScreenBuffer(0x0);
    11f2:	               |                                                                                                                     jsr (a2)
    11f4:	               |                                                                                                                     move.l d0,2904 <eff1_linedrawbuffer>
    eff1_linedrawbuffer[1] = eff1_initScreenBuffer(0x0);
    11fa:	               |                                                                                                                     jsr (a2)
    11fc:	               |                                                                                                                     move.l d0,2908 <eff1_linedrawbuffer+0x4>
    debug_register_bitmap(eff1_screenBuffer, "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1202:	               |                                                                                                                     pea 183f <PutChar+0x17d>
    1208:	               |                                                                                                                     move.l 2900 <eff1_screenBuffer>,-(sp)
    120e:	               |                                                                                                                     lea 1530 <debug_register_bitmap.constprop.0>,a2
    1214:	               |                                                                                                                     jsr (a2)
    debug_register_bitmap(eff1_dumpyard, "dumpyard.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1216:	               |                                                                                                                     pea 1851 <PutChar+0x18f>
    121c:	               |                                                                                                                     move.l 28fc <eff1_dumpyard>,-(sp)
    1222:	               |                                                                                                                     jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[0], "linedrawbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1224:	               |                                                                                                                     pea 185e <PutChar+0x19c>
    122a:	               |                                                                                                                     move.l 2904 <eff1_linedrawbuffer>,-(sp)
    1230:	               |                                                                                                                     jsr (a2)
    debug_register_bitmap(eff1_linedrawbuffer[1], "linedrawbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
    1232:	               |                                                                                                                     lea 28(sp),sp
    1236:	               |                                                                                                                     move.l #6258,(sp)
    123c:	               |                                                                                                                     move.l 2908 <eff1_linedrawbuffer+0x4>,-(sp)
    1242:	               |                                                                                                                     jsr (a2)
    UWORD highword = (ULONG)eff1_screenBuffer >> 16;
    1244:	               |                                                                                                                     move.l 2900 <eff1_screenBuffer>,d0
    124a:	               |                                                                                                                     move.l d0,d1
    124c:	               |                                                                                                                     clr.w d1
    124e:	               |                                                                                                                     swap d1
    1250:	               |                                                                                                                     move.w d1,2040 <eff1_copperList+0x6>
    UWORD lowword = (ULONG)eff1_screenBuffer & 0xffff;
    1256:	               |                                                                                                                     move.w d0,2044 <eff1_copperList+0xa>
    custom->cop1lc = (ULONG)eff1_copperList;
    125c:	               |                                                                                                                     move.l #8250,dff080 <amiga.c.1a16882c+0xdf529e>
}
    1266:	               |                                                                                                                     addq.l #8,sp
    1268:	               '-------------------------------------------------------------------------------------------------------------------- bra.w 2be <main+0x260>

0000126c <SupervisorGetVBR>:
	__asm__ volatile(".short 0x4e7a, 0x0801"); // movec.l vbr, d0
    126c:	.short 0x4e7a
    126e:	btst #115,d1

00001272 <interruptHandler>:
static __attribute__((interrupt)) void interruptHandler() {
    1272:	move.l a0,-(sp)
    1274:	move.l d0,-(sp)
	custom->intreq=(1<<INTB_VERTB); custom->intreq=(1<<INTB_VERTB); //reset vbl req. twice for a4000 bug.
    1276:	movea.l 2926 <custom>,a0
    127c:	move.w #32,156(a0)
    1282:	move.w #32,156(a0)
	frameCounter++;
    1288:	move.w 2924 <frameCounter>,d0
    128e:	addq.w #1,d0
    1290:	move.w d0,2924 <frameCounter>
}
    1296:	move.l (sp)+,d0
    1298:	movea.l (sp)+,a0
    129a:	rte

0000129c <KPrintF>:
void KPrintF(const char* fmt, ...) {
    129c:	    lea -128(sp),sp
    12a0:	    movem.l a2-a3/a6,-(sp)
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
    12a4:	    move.w f0ff60 <amiga.c.1a16882c+0xf0617e>,d0
    12aa:	    cmpi.w #20153,d0
    12ae:	,-- beq.s 12da <KPrintF+0x3e>
    12b0:	|   cmpi.w #-24562,d0
    12b4:	+-- beq.s 12da <KPrintF+0x3e>
		RawDoFmt((CONST_STRPTR)fmt, vl, KPutCharX, 0);
    12b6:	|   movea.l 292e <SysBase>,a6
    12bc:	|   movea.l 144(sp),a0
    12c0:	|   lea 148(sp),a1
    12c4:	|   lea 16b4 <KPutCharX>,a2
    12ca:	|   suba.l a3,a3
    12cc:	|   jsr -522(a6)
}
    12d0:	|   movem.l (sp)+,a2-a3/a6
    12d4:	|   lea 128(sp),sp
    12d8:	|   rts
		RawDoFmt((CONST_STRPTR)fmt, vl, PutChar, temp);
    12da:	'-> movea.l 292e <SysBase>,a6
    12e0:	    movea.l 144(sp),a0
    12e4:	    lea 148(sp),a1
    12e8:	    lea 16c2 <PutChar>,a2
    12ee:	    lea 12(sp),a3
    12f2:	    jsr -522(a6)
		UaeDbgLog(86, temp);
    12f6:	    move.l a3,-(sp)
    12f8:	    pea 56 <_start+0x56>
    12fc:	    jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
    1302:	    addq.l #8,sp
}
    1304:	    movem.l (sp)+,a2-a3/a6
    1308:	    lea 128(sp),sp
    130c:	    rts

0000130e <eff1_initScreenBuffer.constprop.0>:
ULONG *eff1_initScreenBuffer(ULONG pattern)
    130e:	       move.l a6,-(sp)
    1310:	       move.l a2,-(sp)
    ULONG *retval = AllocMem( bytesize+12, requirements );
    1312:	       movea.l 292e <SysBase>,a6
    1318:	       move.l #10252,d0
    131e:	       moveq #2,d1
    1320:	       jsr -198(a6)
    1324:	       movea.l d0,a2
    if( retval == 0) {
    1326:	       tst.l d0
    1328:	   ,-- beq.s 1382 <eff1_initScreenBuffer.constprop.0+0x74>
    retval[0] = 0xDEADBEEF;
    132a:	   |   move.l #-559038737,(a2)
    retval[1] = bytesize;
    1330:	   |   move.l #10240,4(a2)
    retval += 2;
    1338:	   |   move.l a2,d0
    133a:	   |   addq.l #8,d0
    *endmarker = 0xBEEFDEAD;
    133c:	   |   move.l #-1091576147,10248(a2)
    1344:	   |   move.l a2,d1
    1346:	   |   addi.l #10248,d1
    134c:	   |   movea.l d0,a0

void sup_fillLong( ULONG *target, ULONG pattern, ULONG lines,
                                            ULONG linelength, ULONG mod ) {
  for( ULONG i=0;i<lines; i++) {
    for( ULONG i2=0;i2<linelength;i2++)
      *target++ = pattern;
    134e:	,--|-> clr.l (a0)
    1350:	|  |   clr.l 4(a0)
    1354:	|  |   clr.l 8(a0)
    1358:	|  |   clr.l 12(a0)
    135c:	|  |   clr.l 16(a0)
    1360:	|  |   clr.l 20(a0)
    1364:	|  |   clr.l 24(a0)
    1368:	|  |   clr.l 28(a0)
    136c:	|  |   clr.l 32(a0)
    1370:	|  |   lea 40(a0),a0
    1374:	|  |   clr.l -4(a0)
  for( ULONG i=0;i<lines; i++) {
    1378:	|  |   cmpa.l d1,a0
    137a:	+--|-- bne.s 134e <eff1_initScreenBuffer.constprop.0+0x40>
}
    137c:	|  |   movea.l (sp)+,a2
    137e:	|  |   movea.l (sp)+,a6
    1380:	|  |   rts
        KPrintF("sup_AllocVec: Allocation of ram failed. Reboot recommended\n", 40);
    1382:	|  '-> pea 28 <_start+0x28>
    1386:	|      pea 16c6 <PutChar+0x4>
    138c:	|      jsr 129c <KPrintF>
        Exit(1);
    1392:	|      movea.l 292a <DOSBase>,a6
    1398:	|      moveq #1,d1
    139a:	|      jsr -144(a6)
    139e:	|      addq.l #8,sp
    retval[0] = 0xDEADBEEF;
    13a0:	|      move.l #-559038737,(a2)
    retval[1] = bytesize;
    13a6:	|      move.l #10240,4(a2)
    retval += 2;
    13ae:	|      move.l a2,d0
    13b0:	|      addq.l #8,d0
    *endmarker = 0xBEEFDEAD;
    13b2:	|      move.l #-1091576147,10248(a2)
    13ba:	|      move.l a2,d1
    13bc:	|      addi.l #10248,d1
    13c2:	|      movea.l d0,a0
    13c4:	'----- bra.s 134e <eff1_initScreenBuffer.constprop.0+0x40>

000013c6 <warpmode>:
	count = __fini_array_end - __fini_array_start;
	for (i = count; i > 0; i--)
		__fini_array_start[i - 1]();
}

void warpmode(int on) { // bool
    13c6:	       subq.l #4,sp
    13c8:	       move.l a5,-(sp)
	long(*UaeConf)(long mode, int index, const char* param, int param_len, char* outbuf, int outbuf_len);
	UaeConf = (long(*)(long, int, const char*, int, char*, int))0xf0ff60;
	if(*((UWORD *)UaeConf) == 0x4eb9 || *((UWORD *)UaeConf) == 0xa00e) {
    13ca:	       move.w f0ff60 <amiga.c.1a16882c+0xf0617e>,d0
    13d0:	       cmpi.w #20153,d0
    13d4:	   ,-- beq.s 13e2 <warpmode+0x1c>
    13d6:	   |   cmpi.w #-24562,d0
    13da:	   +-- beq.s 13e2 <warpmode+0x1c>
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
	}
}
    13dc:	   |   movea.l (sp)+,a5
    13de:	   |   addq.l #4,sp
    13e0:	   |   rts
		UaeConf(82, -1, on ? "cpu_speed max" : "cpu_speed real", 0, &outbuf, 1);
    13e2:	   '-> tst.l 12(sp)
    13e6:	,----- beq.w 148e <warpmode+0xc8>
    13ea:	|      pea 1 <_start+0x1>
    13ee:	|      lea 11(sp),a5
    13f2:	|      move.l a5,-(sp)
    13f4:	|      clr.l -(sp)
    13f6:	|      pea 1770 <PutChar+0xae>
    13fc:	|      pea ffffffff <amiga.c.1a16882c+0xffff621d>
    1400:	|      pea 52 <_start+0x52>
    1404:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
    140a:	|      pea 1 <_start+0x1>
    140e:	|      move.l a5,-(sp)
    1410:	|      clr.l -(sp)
    1412:	|      pea 177e <PutChar+0xbc>
    1418:	|      pea ffffffff <amiga.c.1a16882c+0xffff621d>
    141c:	|      pea 52 <_start+0x52>
    1420:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
    1426:	|      lea 48(sp),sp
    142a:	|      pea 1 <_start+0x1>
    142e:	|      move.l a5,-(sp)
    1430:	|      clr.l -(sp)
    1432:	|      pea 1794 <PutChar+0xd2>
    1438:	|      pea ffffffff <amiga.c.1a16882c+0xffff621d>
    143c:	|      pea 52 <_start+0x52>
    1440:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
    1446:	|      pea 1 <_start+0x1>
    144a:	|      move.l a5,-(sp)
    144c:	|      clr.l -(sp)
    144e:	|      pea 17b1 <PutChar+0xef>
    1454:	|      pea ffffffff <amiga.c.1a16882c+0xffff621d>
    1458:	|      pea 52 <_start+0x52>
    145c:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
    1462:	|      lea 48(sp),sp
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
    1466:	|      move.l #5890,d0
    146c:	|      pea 1 <_start+0x1>
    1470:	|      move.l a5,-(sp)
    1472:	|      clr.l -(sp)
    1474:	|      move.l d0,-(sp)
    1476:	|      pea ffffffff <amiga.c.1a16882c+0xffff621d>
    147a:	|      pea 52 <_start+0x52>
    147e:	|      jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
}
    1484:	|      lea 24(sp),sp
    1488:	|  ,-> movea.l (sp)+,a5
    148a:	|  |   addq.l #4,sp
    148c:	|  |   rts
		UaeConf(82, -1, on ? "cpu_speed max" : "cpu_speed real", 0, &outbuf, 1);
    148e:	'--|-> pea 1 <_start+0x1>
    1492:	   |   lea 11(sp),a5
    1496:	   |   move.l a5,-(sp)
    1498:	   |   clr.l -(sp)
    149a:	   |   pea 1717 <PutChar+0x55>
    14a0:	   |   pea ffffffff <amiga.c.1a16882c+0xffff621d>
    14a4:	   |   pea 52 <_start+0x52>
    14a8:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
    14ae:	   |   pea 1 <_start+0x1>
    14b2:	   |   move.l a5,-(sp)
    14b4:	   |   clr.l -(sp)
    14b6:	   |   pea 1726 <PutChar+0x64>
    14bc:	   |   pea ffffffff <amiga.c.1a16882c+0xffff621d>
    14c0:	   |   pea 52 <_start+0x52>
    14c4:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
    14ca:	   |   lea 48(sp),sp
    14ce:	   |   pea 1 <_start+0x1>
    14d2:	   |   move.l a5,-(sp)
    14d4:	   |   clr.l -(sp)
    14d6:	   |   pea 173b <PutChar+0x79>
    14dc:	   |   pea ffffffff <amiga.c.1a16882c+0xffff621d>
    14e0:	   |   pea 52 <_start+0x52>
    14e4:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
    14ea:	   |   pea 1 <_start+0x1>
    14ee:	   |   move.l a5,-(sp)
    14f0:	   |   clr.l -(sp)
    14f2:	   |   pea 1757 <PutChar+0x95>
    14f8:	   |   pea ffffffff <amiga.c.1a16882c+0xffff621d>
    14fc:	   |   pea 52 <_start+0x52>
    1500:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
    1506:	   |   lea 48(sp),sp
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
    150a:	   |   move.l #5900,d0
    1510:	   |   pea 1 <_start+0x1>
    1514:	   |   move.l a5,-(sp)
    1516:	   |   clr.l -(sp)
    1518:	   |   move.l d0,-(sp)
    151a:	   |   pea ffffffff <amiga.c.1a16882c+0xffff621d>
    151e:	   |   pea 52 <_start+0x52>
    1522:	   |   jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
}
    1528:	   |   lea 24(sp),sp
    152c:	   '-- bra.w 1488 <warpmode+0xc2>

00001530 <debug_register_bitmap.constprop.0>:
	while(*source && --num > 0)
		*destination++ = *source++;
	*destination = '\0';
}

void debug_register_bitmap(const void* addr, const char* name, short width, short height, short numPlanes, unsigned short flags) {
    1530:	       link.w a5,#-56
    1534:	       move.l a2,-(sp)
    1536:	       movea.l 12(a5),a1
	struct debug_resource resource = {
    153a:	       clr.l -42(a5)
    153e:	       clr.l -38(a5)
    1542:	       clr.l -34(a5)
    1546:	       clr.l -30(a5)
    154a:	       clr.l -26(a5)
    154e:	       clr.l -22(a5)
    1552:	       clr.l -18(a5)
    1556:	       clr.l -14(a5)
    155a:	       clr.w -10(a5)
    155e:	       move.l 8(a5),-50(a5)
    1564:	       move.l #10240,-46(a5)
    156c:	       clr.w -8(a5)
    1570:	       move.w #320,-6(a5)
    1576:	       move.w #256,-4(a5)
    157c:	       move.w #1,-2(a5)
	while(*source && --num > 0)
    1582:	       move.b (a1),d0
    1584:	       lea -42(a5),a0
    1588:	,----- beq.s 15a0 <debug_register_bitmap.constprop.0+0x70>
    158a:	|      lea -11(a5),a2
    158e:	|      move.l a2,-54(a5)
		*destination++ = *source++;
    1592:	|  ,-> addq.l #1,a1
    1594:	|  |   move.b d0,(a0)+
	while(*source && --num > 0)
    1596:	|  |   move.b (a1),d0
    1598:	+--|-- beq.s 15a0 <debug_register_bitmap.constprop.0+0x70>
    159a:	|  |   cmpa.l -54(a5),a0
    159e:	|  '-- bne.s 1592 <debug_register_bitmap.constprop.0+0x62>
	*destination = '\0';
    15a0:	'----> clr.b (a0)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
    15a2:	       move.w f0ff60 <amiga.c.1a16882c+0xf0617e>,d0
    15a8:	       cmpi.w #20153,d0
    15ac:	   ,-- beq.s 15bc <debug_register_bitmap.constprop.0+0x8c>
    15ae:	   |   cmpi.w #-24562,d0
    15b2:	   +-- beq.s 15bc <debug_register_bitmap.constprop.0+0x8c>
	if (flags & debug_resource_bitmap_masked)
		resource.size *= 2;

	my_strncpy(resource.name, name, sizeof(resource.name));
	debug_cmd(barto_cmd_register_resource, (unsigned int)&resource, 0, 0);
}
    15b4:	   |   movea.l -60(a5),a2
    15b8:	   |   unlk a5
    15ba:	   |   rts
		UaeLib(88, arg1, arg2, arg3, arg4);
    15bc:	   '-> clr.l -(sp)
    15be:	       clr.l -(sp)
    15c0:	       pea -50(a5)
    15c4:	       pea 4 <_start+0x4>
    15c8:	       pea 58 <_start+0x58>
    15cc:	       jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
}
    15d2:	       lea 20(sp),sp
}
    15d6:	       movea.l -60(a5),a2
    15da:	       unlk a5
    15dc:	       rts

000015de <sup_waitVBL>:
void sup_waitVBL() {
    15de:	             subq.l #8,sp
    15e0:	             move.l a5,-(sp)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
    15e2:	             move.w f0ff60 <amiga.c.1a16882c+0xf0617e>,d1
    15e8:	             cmpi.w #20153,d1
    15ec:	      ,----- beq.s 166c <sup_waitVBL+0x8e>
    15ee:	      |      cmpi.w #-24562,d1
    15f2:	      +----- beq.s 166c <sup_waitVBL+0x8e>
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    15f4:	,-----|----> move.l dff004 <amiga.c.1a16882c+0xdf5222>,d0
    15fa:	|     |      move.l d0,4(sp)
		vpos&=0x1ff00;
    15fe:	|     |      move.l 4(sp),d0
    1602:	|     |      andi.l #130816,d0
    1608:	|     |      move.l d0,4(sp)
		if (vpos!=(301<<8))
    160c:	|     |      move.l 4(sp),d0
    1610:	|     |      cmpi.l #77056,d0
    1616:	+-----|----- beq.s 15f4 <sup_waitVBL+0x16>
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    1618:	|  ,--|----> move.l dff004 <amiga.c.1a16882c+0xdf5222>,d0
    161e:	|  |  |      move.l d0,8(sp)
		vpos&=0x1ff00;
    1622:	|  |  |      move.l 8(sp),d0
    1626:	|  |  |      andi.l #130816,d0
    162c:	|  |  |      move.l d0,8(sp)
		if (vpos==(301<<8))
    1630:	|  |  |      move.l 8(sp),d0
    1634:	|  |  |      cmpi.l #77056,d0
    163a:	|  +--|----- bne.s 1618 <sup_waitVBL+0x3a>
    163c:	|  |  |      cmpi.w #20153,d1
    1640:	|  |  |  ,-- beq.s 164e <sup_waitVBL+0x70>
    1642:	|  |  |  |   cmpi.w #-24562,d1
    1646:	|  |  |  +-- beq.s 164e <sup_waitVBL+0x70>
}
    1648:	|  |  |  |   movea.l (sp)+,a5
    164a:	|  |  |  |   addq.l #8,sp
    164c:	|  |  |  |   rts
		UaeLib(88, arg1, arg2, arg3, arg4);
    164e:	|  |  |  '-> clr.l -(sp)
    1650:	|  |  |      clr.l -(sp)
    1652:	|  |  |      clr.l -(sp)
    1654:	|  |  |      pea 5 <_start+0x5>
    1658:	|  |  |      pea 58 <_start+0x58>
    165c:	|  |  |      jsr f0ff60 <amiga.c.1a16882c+0xf0617e>
}
    1662:	|  |  |      lea 20(sp),sp
    1666:	|  |  |      movea.l (sp)+,a5
    1668:	|  |  |      addq.l #8,sp
    166a:	|  |  |      rts
		UaeLib(88, arg1, arg2, arg3, arg4);
    166c:	|  |  '----> clr.l -(sp)
    166e:	|  |         clr.l -(sp)
    1670:	|  |         pea 1 <_start+0x1>
    1674:	|  |         pea 5 <_start+0x5>
    1678:	|  |         pea 58 <_start+0x58>
    167c:	|  |         movea.l #15794016,a5
    1682:	|  |         jsr (a5)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
    1684:	|  |         move.w (a5),d1
}
    1686:	|  |         lea 20(sp),sp
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    168a:	|  |         move.l dff004 <amiga.c.1a16882c+0xdf5222>,d0
    1690:	|  |         move.l d0,4(sp)
		vpos&=0x1ff00;
    1694:	|  |         move.l 4(sp),d0
    1698:	|  |         andi.l #130816,d0
    169e:	|  |         move.l d0,4(sp)
		if (vpos!=(301<<8))
    16a2:	|  |         move.l 4(sp),d0
    16a6:	|  |         cmpi.l #77056,d0
    16ac:	'--|-------- beq.w 15f4 <sup_waitVBL+0x16>
    16b0:	   '-------- bra.w 1618 <sup_waitVBL+0x3a>

000016b4 <KPutCharX>:
	.type KPutCharX, function
	.globl	KPutCharX

KPutCharX:
	.cfi_startproc
    move.l  a6, -(sp)
    16b4:	move.l a6,-(sp)
	.cfi_adjust_cfa_offset 4
    move.l  4.w, a6
    16b6:	movea.l 4 <_start+0x4>,a6
    jsr     -0x204(a6)
    16ba:	jsr -516(a6)
    move.l (sp)+, a6
    16be:	movea.l (sp)+,a6
	.cfi_adjust_cfa_offset -4
    rts
    16c0:	rts

000016c2 <PutChar>:
	.type PutChar, function
	.globl	PutChar

PutChar:
	.cfi_startproc
	move.b d0, (a3)+
    16c2:	move.b d0,(a3)+
	rts
    16c4:	rts
