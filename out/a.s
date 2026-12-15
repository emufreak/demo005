
out/a.elf:     file format elf32-m68k


Disassembly of section .text:

00000000 <_start>:
extern void (*__init_array_start[])() __attribute__((weak));
extern void (*__init_array_end[])() __attribute__((weak));
extern void (*__fini_array_start[])() __attribute__((weak));
extern void (*__fini_array_end[])() __attribute__((weak));

__attribute__((used)) __attribute__((section(".text.unlikely"))) void _start() {
       0:	       subq.l #8,sp
	// initialize globals, ctors etc.
	unsigned long count;
	unsigned long i;

	count = __preinit_array_end - __preinit_array_start;
       2:	       move.l #13472,d0
       8:	       subi.l #13472,d0
       e:	       asr.l #2,d0
      10:	       move.l d0,(sp)
	for (i = 0; i < count; i++)
      12:	       clr.l 4(sp)
      16:	   ,-- bra.s 32 <_start+0x32>
		__preinit_array_start[i]();
      18:	,--|-> move.l 4(sp),d0
      1c:	|  |   add.l d0,d0
      1e:	|  |   movea.l d0,a1
      20:	|  |   adda.l d0,a1
      22:	|  |   lea 34a0 <eff1_data>,a0
      28:	|  |   movea.l (0,a1,a0.l),a0
      2c:	|  |   jsr (a0)
	for (i = 0; i < count; i++)
      2e:	|  |   addq.l #1,4(sp)
      32:	|  '-> move.l 4(sp),d0
      36:	|      cmp.l (sp),d0
      38:	'----- bcs.s 18 <_start+0x18>

	count = __init_array_end - __init_array_start;
      3a:	       move.l #13472,d0
      40:	       subi.l #13472,d0
      46:	       asr.l #2,d0
      48:	       move.l d0,(sp)
	for (i = 0; i < count; i++)
      4a:	       clr.l 4(sp)
      4e:	   ,-- bra.s 6a <_start+0x6a>
		__init_array_start[i]();
      50:	,--|-> move.l 4(sp),d0
      54:	|  |   add.l d0,d0
      56:	|  |   movea.l d0,a1
      58:	|  |   adda.l d0,a1
      5a:	|  |   lea 34a0 <eff1_data>,a0
      60:	|  |   movea.l (0,a1,a0.l),a0
      64:	|  |   jsr (a0)
	for (i = 0; i < count; i++)
      66:	|  |   addq.l #1,4(sp)
      6a:	|  '-> move.l 4(sp),d0
      6e:	|      cmp.l (sp),d0
      70:	'----- bcs.s 50 <_start+0x50>

	main();
      72:	       jsr b8 <main>

	// call dtors
	count = __fini_array_end - __fini_array_start;
      78:	       move.l #13472,d0
      7e:	       subi.l #13472,d0
      84:	       asr.l #2,d0
      86:	       move.l d0,(sp)
	for (i = count; i > 0; i--)
      88:	       move.l (sp),4(sp)
      8c:	   ,-- bra.s aa <_start+0xaa>
		__fini_array_start[i - 1]();
      8e:	,--|-> move.l 4(sp),d0
      92:	|  |   subq.l #1,d0
      94:	|  |   add.l d0,d0
      96:	|  |   movea.l d0,a1
      98:	|  |   adda.l d0,a1
      9a:	|  |   lea 34a0 <eff1_data>,a0
      a0:	|  |   movea.l (0,a1,a0.l),a0
      a4:	|  |   jsr (a0)
	for (i = count; i > 0; i--)
      a6:	|  |   subq.l #1,4(sp)
      aa:	|  '-> tst.l 4(sp)
      ae:	'----- bne.s 8e <_start+0x8e>
}
      b0:	       nop
      b2:	       nop
      b4:	       addq.l #8,sp
      b6:	       rts

000000b8 <main>:
static void Wait10() { WaitLine(0x10); }
static void Wait11() { WaitLine(0x11); }
static void Wait12() { WaitLine(0x12); }
static void Wait13() { WaitLine(0x13); }

int main() {
      b8:	                movem.l d2-d3/d7/a2/a6,-(sp)
	SysBase = *((struct ExecBase**)4UL);
      bc:	                movea.l 4 <_start+0x4>,a6
      c0:	                move.l a6,3536 <SysBase>
	custom = (struct Custom*)0xdff000;
      c6:	                move.l #14675968,353c <custom>

	// We will use the graphics library only to locate and restore the system copper list once we are through.
	GfxBase = (struct GfxBase *)OpenLibrary((CONST_STRPTR)"graphics.library",0);
      d0:	                lea 1457 <PutChar+0x23d>,a1
      d6:	                moveq #0,d0
      d8:	                jsr -552(a6)
      dc:	                move.l d0,3532 <GfxBase>
	if (!GfxBase)
      e2:	      ,-------- beq.w 438 <main+0x380>
		Exit(0);

	// used for printing
	DOSBase = (struct DosLibrary*)OpenLibrary((CONST_STRPTR)"dos.library", 0);
      e6:	      |         movea.l 3536 <SysBase>,a6
      ec:	      |         lea 1468 <PutChar+0x24e>,a1
      f2:	      |         moveq #0,d0
      f4:	      |         jsr -552(a6)
      f8:	      |         move.l d0,352e <DOSBase>
	if (!DOSBase)
      fe:	,-----|-------- beq.w 34a <main+0x292>
		Exit(0);

	KPrintF("Hello debugger from Amiga!\n");
     102:	|  ,--|-------> pea 1474 <PutChar+0x25a>
     108:	|  |  |         jsr ce4 <KPrintF>

	Write(Output(), (APTR)"Hello console!\n", 15);
     10e:	|  |  |         movea.l 352e <DOSBase>,a6
     114:	|  |  |         jsr -60(a6)
     118:	|  |  |         movea.l 352e <DOSBase>,a6
     11e:	|  |  |         move.l d0,d1
     120:	|  |  |         move.l #5264,d2
     126:	|  |  |         moveq #15,d3
     128:	|  |  |         jsr -48(a6)
	Delay(50);
     12c:	|  |  |         movea.l 352e <DOSBase>,a6
     132:	|  |  |         moveq #50,d1
     134:	|  |  |         jsr -198(a6)

	warpmode(1);
     138:	|  |  |         pea 1 <_start+0x1>
     13c:	|  |  |         lea d4e <warpmode>,a2
     142:	|  |  |         jsr (a2)
	// TODO: precalc stuff here

    warpmode(0);
     144:	|  |  |         clr.l -(sp)
     146:	|  |  |         jsr (a2)
	Forbid();
     148:	|  |  |         movea.l 3536 <SysBase>,a6
     14e:	|  |  |         jsr -132(a6)
	SystemADKCON=custom->adkconr;
     152:	|  |  |         movea.l 353c <custom>,a0
     158:	|  |  |         move.w 16(a0),d0
     15c:	|  |  |         move.w d0,3520 <SystemADKCON>
	SystemInts=custom->intenar;
     162:	|  |  |         move.w 28(a0),d0
     166:	|  |  |         move.w d0,3524 <SystemInts>
	SystemDMA=custom->dmaconr;
     16c:	|  |  |         move.w 2(a0),d0
     170:	|  |  |         move.w d0,3522 <SystemDMA>
	ActiView=GfxBase->ActiView; //store current view
     176:	|  |  |         movea.l 3532 <GfxBase>,a6
     17c:	|  |  |         move.l 34(a6),351c <ActiView>
	LoadView(0);
     184:	|  |  |         suba.l a1,a1
     186:	|  |  |         jsr -222(a6)
	WaitTOF();
     18a:	|  |  |         movea.l 3532 <GfxBase>,a6
     190:	|  |  |         jsr -270(a6)
	WaitTOF();
     194:	|  |  |         movea.l 3532 <GfxBase>,a6
     19a:	|  |  |         jsr -270(a6)
	sup_waitVBL();
     19e:	|  |  |         lea 1114 <sup_waitVBL>,a2
     1a4:	|  |  |         jsr (a2)
	sup_waitVBL();
     1a6:	|  |  |         jsr (a2)
	OwnBlitter();
     1a8:	|  |  |         movea.l 3532 <GfxBase>,a6
     1ae:	|  |  |         jsr -456(a6)
	WaitBlit();
     1b2:	|  |  |         movea.l 3532 <GfxBase>,a6
     1b8:	|  |  |         jsr -228(a6)
	Disable();
     1bc:	|  |  |         movea.l 3536 <SysBase>,a6
     1c2:	|  |  |         jsr -120(a6)
	custom->intena=0x7fff;//disable all interrupts
     1c6:	|  |  |         movea.l 353c <custom>,a0
     1cc:	|  |  |         move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
     1d2:	|  |  |         move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
     1d8:	|  |  |         move.w #32767,150(a0)
     1de:	|  |  |         lea 12(sp),sp
	for(int a=0;a<32;a++)
     1e2:	|  |  |         moveq #0,d1
		custom->color[a]=0;
     1e4:	|  |  |     ,-> move.l d1,d0
     1e6:	|  |  |     |   addi.l #192,d0
     1ec:	|  |  |     |   add.l d0,d0
     1ee:	|  |  |     |   move.w #0,(0,a0,d0.l)
	for(int a=0;a<32;a++)
     1f4:	|  |  |     |   addq.l #1,d1
     1f6:	|  |  |     |   moveq #32,d0
     1f8:	|  |  |     |   cmp.l d1,d0
     1fa:	|  |  |     +-- bne.s 1e4 <main+0x12c>
	sup_waitVBL();
     1fc:	|  |  |     |   jsr (a2)
	sup_waitVBL();
     1fe:	|  |  |     |   jsr (a2)
	if (SysBase->AttnFlags & AFF_68010)
     200:	|  |  |     |   movea.l 3536 <SysBase>,a6
     206:	|  |  |     |   btst #0,297(a6)
     20c:	|  |  |  ,--|-- beq.w 464 <main+0x3ac>
		vbr = (APTR)Supervisor((ULONG (*)())SupervisorGetVBR);
     210:	|  |  |  |  |   move.l #4538,d7
     216:	|  |  |  |  |   exg d7,a5
     218:	|  |  |  |  |   jsr -30(a6)
     21c:	|  |  |  |  |   exg d7,a5
	VBR=GetVBR();
     21e:	|  |  |  |  |   move.l d0,352a <VBR>
	return *(volatile APTR*)(((UBYTE*)VBR)+0x6c);
     224:	|  |  |  |  |   movea.l 352a <VBR>,a0
     22a:	|  |  |  |  |   move.l 108(a0),d0
	SystemIrq=GetInterruptHandler(); //store interrupt register
     22e:	|  |  |  |  |   move.l d0,3526 <SystemIrq>

	TakeSystem();
	sup_waitVBL();
     234:	|  |  |  |  |   jsr (a2)
	// DEMO
    custom->dmacon = 0x83ff;
     236:	|  |  |  |  |   movea.l 353c <custom>,a0
     23c:	|  |  |  |  |   move.w #-31745,150(a0)
	custom->intena=0xc020;//Enable vblank
     242:	|  |  |  |  |   move.w #-16352,154(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
     248:	|  |  |  |  |   movea.l 352a <VBR>,a1
     24e:	|  |  |  |  |   move.l #4544,108(a1)
	SetInterruptHandler((APTR)interruptHandler);
	custom->intena = INTF_SETCLR | INTF_INTEN | INTF_VERTB;
     256:	|  |  |  |  |   move.w #-16352,154(a0)

	custom->intreq=(1<<INTB_VERTB);//reset vbl req
     25c:	|  |  |  |  |   move.w #32,156(a0)

    controlDemo();
     262:	|  |  |  |  |   jsr ccc <controlDemo>
	sup_waitVBL();
     268:	|  |  |  |  |   jsr (a2)
	WaitBlit();
     26a:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     270:	|  |  |  |  |   jsr -228(a6)
	custom->intena=0x7fff;//disable all interrupts
     274:	|  |  |  |  |   movea.l 353c <custom>,a0
     27a:	|  |  |  |  |   move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
     280:	|  |  |  |  |   move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
     286:	|  |  |  |  |   move.w #32767,150(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
     28c:	|  |  |  |  |   movea.l 352a <VBR>,a1
     292:	|  |  |  |  |   move.l 3526 <SystemIrq>,108(a1)
	custom->cop1lc=(ULONG)GfxBase->copinit;
     29a:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     2a0:	|  |  |  |  |   move.l 38(a6),128(a0)
	custom->cop2lc=(ULONG)GfxBase->LOFlist;
     2a6:	|  |  |  |  |   move.l 50(a6),132(a0)
	custom->copjmp1=0x7fff; //start coppper
     2ac:	|  |  |  |  |   move.w #32767,136(a0)
	custom->intena=SystemInts|0x8000;
     2b2:	|  |  |  |  |   move.w 3524 <SystemInts>,d0
     2b8:	|  |  |  |  |   ori.w #-32768,d0
     2bc:	|  |  |  |  |   move.w d0,154(a0)
	custom->dmacon=SystemDMA|0x8000;
     2c0:	|  |  |  |  |   move.w 3522 <SystemDMA>,d0
     2c6:	|  |  |  |  |   ori.w #-32768,d0
     2ca:	|  |  |  |  |   move.w d0,150(a0)
	custom->adkcon=SystemADKCON|0x8000;
     2ce:	|  |  |  |  |   move.w 3520 <SystemADKCON>,d0
     2d4:	|  |  |  |  |   ori.w #-32768,d0
     2d8:	|  |  |  |  |   move.w d0,158(a0)
	WaitBlit();
     2dc:	|  |  |  |  |   jsr -228(a6)
	DisownBlitter();
     2e0:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     2e6:	|  |  |  |  |   jsr -462(a6)
	Enable();
     2ea:	|  |  |  |  |   movea.l 3536 <SysBase>,a6
     2f0:	|  |  |  |  |   jsr -126(a6)
	LoadView(ActiView);
     2f4:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     2fa:	|  |  |  |  |   movea.l 351c <ActiView>,a1
     300:	|  |  |  |  |   jsr -222(a6)
	WaitTOF();
     304:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     30a:	|  |  |  |  |   jsr -270(a6)
	WaitTOF();
     30e:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     314:	|  |  |  |  |   jsr -270(a6)
	Permit();
     318:	|  |  |  |  |   movea.l 3536 <SysBase>,a6
     31e:	|  |  |  |  |   jsr -138(a6)

	// END
	FreeSystem();

	CloseLibrary((struct Library*)DOSBase);
     322:	|  |  |  |  |   movea.l 3536 <SysBase>,a6
     328:	|  |  |  |  |   movea.l 352e <DOSBase>,a1
     32e:	|  |  |  |  |   jsr -414(a6)
	CloseLibrary((struct Library*)GfxBase);
     332:	|  |  |  |  |   movea.l 3536 <SysBase>,a6
     338:	|  |  |  |  |   movea.l 3532 <GfxBase>,a1
     33e:	|  |  |  |  |   jsr -414(a6)
}
     342:	|  |  |  |  |   moveq #0,d0
     344:	|  |  |  |  |   movem.l (sp)+,d2-d3/d7/a2/a6
     348:	|  |  |  |  |   rts
		Exit(0);
     34a:	>--|--|--|--|-> suba.l a6,a6
     34c:	|  |  |  |  |   moveq #0,d1
     34e:	|  |  |  |  |   jsr -144(a6)
	KPrintF("Hello debugger from Amiga!\n");
     352:	|  |  |  |  |   pea 1474 <PutChar+0x25a>
     358:	|  |  |  |  |   jsr ce4 <KPrintF>
	Write(Output(), (APTR)"Hello console!\n", 15);
     35e:	|  |  |  |  |   movea.l 352e <DOSBase>,a6
     364:	|  |  |  |  |   jsr -60(a6)
     368:	|  |  |  |  |   movea.l 352e <DOSBase>,a6
     36e:	|  |  |  |  |   move.l d0,d1
     370:	|  |  |  |  |   move.l #5264,d2
     376:	|  |  |  |  |   moveq #15,d3
     378:	|  |  |  |  |   jsr -48(a6)
	Delay(50);
     37c:	|  |  |  |  |   movea.l 352e <DOSBase>,a6
     382:	|  |  |  |  |   moveq #50,d1
     384:	|  |  |  |  |   jsr -198(a6)
	warpmode(1);
     388:	|  |  |  |  |   pea 1 <_start+0x1>
     38c:	|  |  |  |  |   lea d4e <warpmode>,a2
     392:	|  |  |  |  |   jsr (a2)
    warpmode(0);
     394:	|  |  |  |  |   clr.l -(sp)
     396:	|  |  |  |  |   jsr (a2)
	Forbid();
     398:	|  |  |  |  |   movea.l 3536 <SysBase>,a6
     39e:	|  |  |  |  |   jsr -132(a6)
	SystemADKCON=custom->adkconr;
     3a2:	|  |  |  |  |   movea.l 353c <custom>,a0
     3a8:	|  |  |  |  |   move.w 16(a0),d0
     3ac:	|  |  |  |  |   move.w d0,3520 <SystemADKCON>
	SystemInts=custom->intenar;
     3b2:	|  |  |  |  |   move.w 28(a0),d0
     3b6:	|  |  |  |  |   move.w d0,3524 <SystemInts>
	SystemDMA=custom->dmaconr;
     3bc:	|  |  |  |  |   move.w 2(a0),d0
     3c0:	|  |  |  |  |   move.w d0,3522 <SystemDMA>
	ActiView=GfxBase->ActiView; //store current view
     3c6:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     3cc:	|  |  |  |  |   move.l 34(a6),351c <ActiView>
	LoadView(0);
     3d4:	|  |  |  |  |   suba.l a1,a1
     3d6:	|  |  |  |  |   jsr -222(a6)
	WaitTOF();
     3da:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     3e0:	|  |  |  |  |   jsr -270(a6)
	WaitTOF();
     3e4:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     3ea:	|  |  |  |  |   jsr -270(a6)
	sup_waitVBL();
     3ee:	|  |  |  |  |   lea 1114 <sup_waitVBL>,a2
     3f4:	|  |  |  |  |   jsr (a2)
	sup_waitVBL();
     3f6:	|  |  |  |  |   jsr (a2)
	OwnBlitter();
     3f8:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     3fe:	|  |  |  |  |   jsr -456(a6)
	WaitBlit();
     402:	|  |  |  |  |   movea.l 3532 <GfxBase>,a6
     408:	|  |  |  |  |   jsr -228(a6)
	Disable();
     40c:	|  |  |  |  |   movea.l 3536 <SysBase>,a6
     412:	|  |  |  |  |   jsr -120(a6)
	custom->intena=0x7fff;//disable all interrupts
     416:	|  |  |  |  |   movea.l 353c <custom>,a0
     41c:	|  |  |  |  |   move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
     422:	|  |  |  |  |   move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
     428:	|  |  |  |  |   move.w #32767,150(a0)
     42e:	|  |  |  |  |   lea 12(sp),sp
	for(int a=0;a<32;a++)
     432:	|  |  |  |  |   moveq #0,d1
     434:	|  |  |  |  '-- bra.w 1e4 <main+0x12c>
		Exit(0);
     438:	|  |  '--|----> movea.l 352e <DOSBase>,a6
     43e:	|  |     |      moveq #0,d1
     440:	|  |     |      jsr -144(a6)
	DOSBase = (struct DosLibrary*)OpenLibrary((CONST_STRPTR)"dos.library", 0);
     444:	|  |     |      movea.l 3536 <SysBase>,a6
     44a:	|  |     |      lea 1468 <PutChar+0x24e>,a1
     450:	|  |     |      moveq #0,d0
     452:	|  |     |      jsr -552(a6)
     456:	|  |     |      move.l d0,352e <DOSBase>
	if (!DOSBase)
     45c:	|  '-----|----- bne.w 102 <main+0x4a>
     460:	'--------|----- bra.w 34a <main+0x292>
	APTR vbr = 0;
     464:	         '----> moveq #0,d0
	VBR=GetVBR();
     466:	                move.l d0,352a <VBR>
	return *(volatile APTR*)(((UBYTE*)VBR)+0x6c);
     46c:	                movea.l 352a <VBR>,a0
     472:	                move.l 108(a0),d0
	SystemIrq=GetInterruptHandler(); //store interrupt register
     476:	                move.l d0,3526 <SystemIrq>
	sup_waitVBL();
     47c:	                jsr (a2)
    custom->dmacon = 0x83ff;
     47e:	                movea.l 353c <custom>,a0
     484:	                move.w #-31745,150(a0)
	custom->intena=0xc020;//Enable vblank
     48a:	                move.w #-16352,154(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
     490:	                movea.l 352a <VBR>,a1
     496:	                move.l #4544,108(a1)
	custom->intena = INTF_SETCLR | INTF_INTEN | INTF_VERTB;
     49e:	                move.w #-16352,154(a0)
	custom->intreq=(1<<INTB_VERTB);//reset vbl req
     4a4:	                move.w #32,156(a0)
    controlDemo();
     4aa:	                jsr ccc <controlDemo>
	sup_waitVBL();
     4b0:	                jsr (a2)
	WaitBlit();
     4b2:	                movea.l 3532 <GfxBase>,a6
     4b8:	                jsr -228(a6)
	custom->intena=0x7fff;//disable all interrupts
     4bc:	                movea.l 353c <custom>,a0
     4c2:	                move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
     4c8:	                move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
     4ce:	                move.w #32767,150(a0)
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
     4d4:	                movea.l 352a <VBR>,a1
     4da:	                move.l 3526 <SystemIrq>,108(a1)
	custom->cop1lc=(ULONG)GfxBase->copinit;
     4e2:	                movea.l 3532 <GfxBase>,a6
     4e8:	                move.l 38(a6),128(a0)
	custom->cop2lc=(ULONG)GfxBase->LOFlist;
     4ee:	                move.l 50(a6),132(a0)
	custom->copjmp1=0x7fff; //start coppper
     4f4:	                move.w #32767,136(a0)
	custom->intena=SystemInts|0x8000;
     4fa:	                move.w 3524 <SystemInts>,d0
     500:	                ori.w #-32768,d0
     504:	                move.w d0,154(a0)
	custom->dmacon=SystemDMA|0x8000;
     508:	                move.w 3522 <SystemDMA>,d0
     50e:	                ori.w #-32768,d0
     512:	                move.w d0,150(a0)
	custom->adkcon=SystemADKCON|0x8000;
     516:	                move.w 3520 <SystemADKCON>,d0
     51c:	                ori.w #-32768,d0
     520:	                move.w d0,158(a0)
	WaitBlit();
     524:	                jsr -228(a6)
	DisownBlitter();
     528:	                movea.l 3532 <GfxBase>,a6
     52e:	                jsr -462(a6)
	Enable();
     532:	                movea.l 3536 <SysBase>,a6
     538:	                jsr -126(a6)
	LoadView(ActiView);
     53c:	                movea.l 3532 <GfxBase>,a6
     542:	                movea.l 351c <ActiView>,a1
     548:	                jsr -222(a6)
	WaitTOF();
     54c:	                movea.l 3532 <GfxBase>,a6
     552:	                jsr -270(a6)
	WaitTOF();
     556:	                movea.l 3532 <GfxBase>,a6
     55c:	                jsr -270(a6)
	Permit();
     560:	                movea.l 3536 <SysBase>,a6
     566:	                jsr -138(a6)
	CloseLibrary((struct Library*)DOSBase);
     56a:	                movea.l 3536 <SysBase>,a6
     570:	                movea.l 352e <DOSBase>,a1
     576:	                jsr -414(a6)
	CloseLibrary((struct Library*)GfxBase);
     57a:	                movea.l 3536 <SysBase>,a6
     580:	                movea.l 3532 <GfxBase>,a1
     586:	                jsr -414(a6)
}
     58a:	                moveq #0,d0
     58c:	                movem.l (sp)+,d2-d3/d7/a2/a6
     590:	                rts

00000592 <rorw>:
__attribute__((always_inline)) inline short MouseRight() { return !((*(volatile UWORD *)0xdff016) & (1 << 10)); }

#define eff1_swapr(a, b) \
  asm ("exg %0,%1" : "+r" (a), "+r" (b))

static inline short rorw(short val, short count) {
     592:	subq.l #4,sp
     594:	move.l 8(sp),d1
     598:	move.l 12(sp),d0
     59c:	move.w d1,d1
     59e:	move.w d1,2(sp)
     5a2:	move.w d0,d0
     5a4:	move.w d0,(sp)
  asm("ror.w %[count],%[val]"
     5a6:	move.w (sp),d1
     5a8:	move.w 2(sp),d0
     5ac:	ror.w d1,d0
     5ae:	move.w d0,2(sp)
      : [val] "+d" (val)
      : [count] "dI" (count));
  return val;
     5b2:	move.w 2(sp),d0
}
     5b6:	addq.l #4,sp
     5b8:	rts

000005ba <eff1_run>:
    0xffff, 0xfffe};

void eff1_run()
{

    KPrintF("Effect001 started!\n");
     5ba:	    pea 121e <PutChar+0x4>
     5c0:	    jsr ce4 <KPrintF>
     5c6:	    addq.l #4,sp

    eff1_initDisplay();
     5c8:	    jsr 5d6 <eff1_initDisplay>

    while (1)
    {
        eff1_loop();
     5ce:	,-> jsr 6fa <eff1_loop>
     5d4:	'-- bra.s 5ce <eff1_run+0x14>

000005d6 <eff1_initDisplay>:
    eff1_cleanUp();
}

void eff1_initDisplay()
{
    eff1_screenBuffer[0] = eff1_initScreenBuffer(0x0);
     5d6:	clr.l -(sp)
     5d8:	jsr 682 <eff1_initScreenBuffer>
     5de:	addq.l #4,sp
     5e0:	move.l d0,3510 <eff1_screenBuffer>
    eff1_screenBuffer[1] = eff1_initScreenBuffer(0x0);
     5e6:	clr.l -(sp)
     5e8:	jsr 682 <eff1_initScreenBuffer>
     5ee:	addq.l #4,sp
     5f0:	move.l d0,3514 <eff1_screenBuffer+0x4>
    eff1_scratchPad = eff1_initScreenBuffer(0x0);
     5f6:	clr.l -(sp)
     5f8:	jsr 682 <eff1_initScreenBuffer>
     5fe:	addq.l #4,sp
     600:	move.l d0,3518 <eff1_scratchPad>

    debug_register_bitmap(eff1_screenBuffer[0], "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     606:	move.l 3510 <eff1_screenBuffer>,d0
     60c:	clr.l -(sp)
     60e:	pea 1 <_start+0x1>
     612:	pea 100 <main+0x48>
     616:	pea 140 <main+0x88>
     61a:	pea 1232 <PutChar+0x18>
     620:	move.l d0,-(sp)
     622:	jsr f2c <debug_register_bitmap>
     628:	lea 24(sp),sp
    debug_register_bitmap(eff1_screenBuffer[1], "screenbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     62c:	move.l 3514 <eff1_screenBuffer+0x4>,d0
     632:	clr.l -(sp)
     634:	pea 1 <_start+0x1>
     638:	pea 100 <main+0x48>
     63c:	pea 140 <main+0x88>
     640:	pea 1244 <PutChar+0x2a>
     646:	move.l d0,-(sp)
     648:	jsr f2c <debug_register_bitmap>
     64e:	lea 24(sp),sp
    debug_register_bitmap(eff1_scratchPad, "scratchpad.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     652:	move.l 3518 <eff1_scratchPad>,d0
     658:	clr.l -(sp)
     65a:	pea 1 <_start+0x1>
     65e:	pea 100 <main+0x48>
     662:	pea 140 <main+0x88>
     666:	pea 1256 <PutChar+0x3c>
     66c:	move.l d0,-(sp)
     66e:	jsr f2c <debug_register_bitmap>
     674:	lea 24(sp),sp

    eff1_setCopper();
     678:	jsr 6b8 <eff1_setCopper>
}
     67e:	nop
     680:	rts

00000682 <eff1_initScreenBuffer>:

ULONG *eff1_initScreenBuffer(ULONG pattern)
{
     682:	subq.l #4,sp
    ULONG *screenbuffer = sup_allocVec(EFF1_BPLSIZE * EFF1_BPLDEPTH, MEMF_CHIP);
     684:	pea 2 <_start+0x2>
     688:	pea 2800 <effect1.c.0a4c0a9f+0x12be>
     68c:	jsr 1032 <sup_allocVec>
     692:	addq.l #8,sp
     694:	move.l d0,(sp)

    sup_fillLong((ULONG *)screenbuffer, pattern, EFF1_BPLHEIGHT * EFF1_BPLDEPTH, EFF1_BPLWIDTH / 4, 0);
     696:	clr.l -(sp)
     698:	pea a <_start+0xa>
     69c:	pea 100 <main+0x48>
     6a0:	move.l 20(sp),-(sp)
     6a4:	move.l 16(sp),-(sp)
     6a8:	jsr 1170 <sup_fillLong>
     6ae:	lea 20(sp),sp

    return screenbuffer;
     6b2:	move.l (sp),d0
}
     6b4:	addq.l #4,sp
     6b6:	rts

000006b8 <eff1_setCopper>:

void eff1_setCopper()
{
     6b8:	subq.l #8,sp
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     6ba:	move.l #14675968,4(sp)
    UWORD highword = (ULONG)eff1_screenBuffer[0] >> 16;
     6c2:	move.l 3510 <eff1_screenBuffer>,d0
     6c8:	clr.w d0
     6ca:	swap d0
     6cc:	move.w d0,2(sp)
    UWORD lowword = (ULONG)eff1_screenBuffer[0] & 0xffff;
     6d0:	move.l 3510 <eff1_screenBuffer>,d0
     6d6:	move.w d0,(sp)

    eff1_copperList[BPL1PTH_COPPER_OFFSET] = highword;
     6d8:	move.w 2(sp),34ec <eff1_copperList+0x6>
    eff1_copperList[BPL1PTL_COPPER_OFFSET] = lowword;
     6e0:	move.w (sp),34f0 <eff1_copperList+0xa>
    custom->cop1lc = (ULONG)eff1_copperList;
     6e6:	move.l #13542,d0
     6ec:	movea.l 4(sp),a0
     6f0:	move.l d0,128(a0)
}
     6f4:	nop
     6f6:	addq.l #8,sp
     6f8:	rts

000006fa <eff1_loop>:
    120,120,150,200
};

void eff1_loop()
{
    sup_waitVBL();
     6fa:	jsr 1114 <sup_waitVBL>
    eff1_clear();
     700:	jsr 72a <eff1_clear>
    eff1_draw();
     706:	jsr 7e8 <eff1_draw>
    eff1_checkScreen();
     70c:	jsr c84 <eff1_checkScreen>
    eff1_swapbuffer();
     712:	jsr 7be <eff1_swapbuffer>
    KPrintF("Effect001 loop!\n");
     718:	pea 1265 <PutChar+0x4b>
     71e:	jsr ce4 <KPrintF>
     724:	addq.l #4,sp
}
     726:	nop
     728:	rts

0000072a <eff1_clear>:

void eff1_clear()
{
    eff1_clearRegion( (UWORD *) eff1_screenBuffer[1]);
     72a:	move.l 3514 <eff1_screenBuffer+0x4>,d0
     730:	move.l d0,-(sp)
     732:	jsr 74e <eff1_clearRegion>
     738:	addq.l #4,sp
    eff1_clearRegion( (UWORD *) eff1_scratchPad);
     73a:	move.l 3518 <eff1_scratchPad>,d0
     740:	move.l d0,-(sp)
     742:	jsr 74e <eff1_clearRegion>
     748:	addq.l #4,sp
}
     74a:	nop
     74c:	rts

0000074e <eff1_clearRegion>:

void eff1_clearRegion( UWORD *cleartarget)
{
     74e:	subq.l #4,sp
     750:	move.l a6,-(sp)
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     752:	move.l #14675968,4(sp)
    WaitBlit();
     75a:	move.l 3532 <GfxBase>,d0
     760:	movea.l d0,a6
     762:	jsr -228(a6)

    custom->bltadat = 0x0000;
     766:	movea.l 4(sp),a0
     76a:	move.w #0,116(a0)
    custom->bltafwm = 0xffff;
     770:	movea.l 4(sp),a0
     774:	move.w #-1,68(a0)
    custom->bltalwm = 0xffff;
     77a:	movea.l 4(sp),a0
     77e:	move.w #-1,70(a0)
    custom->bltdmod = 0;
     784:	movea.l 4(sp),a0
     788:	move.w #0,102(a0)

    custom->bltcon0 = 0x1f0;
     78e:	movea.l 4(sp),a0
     792:	move.w #496,64(a0)
    custom->bltcon1 = 0;
     798:	movea.l 4(sp),a0
     79c:	move.w #0,66(a0)

    custom->bltdpt = cleartarget;
     7a2:	movea.l 4(sp),a0
     7a6:	move.l 12(sp),84(a0)
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     7ac:	movea.l 4(sp),a0
     7b0:	move.w #16404,88(a0)
}
     7b6:	nop
     7b8:	movea.l (sp)+,a6
     7ba:	addq.l #4,sp
     7bc:	rts

000007be <eff1_swapbuffer>:

void eff1_swapbuffer()
{
     7be:	subq.l #4,sp
    ULONG tmp = (ULONG)eff1_screenBuffer[0];
     7c0:	move.l 3510 <eff1_screenBuffer>,d0
     7c6:	move.l d0,(sp)
    eff1_screenBuffer[0] = eff1_screenBuffer[1];
     7c8:	move.l 3514 <eff1_screenBuffer+0x4>,d0
     7ce:	move.l d0,3510 <eff1_screenBuffer>
    eff1_screenBuffer[1] = (ULONG *)tmp;
     7d4:	move.l (sp),d0
     7d6:	move.l d0,3514 <eff1_screenBuffer+0x4>

    eff1_setCopper();
     7dc:	jsr 6b8 <eff1_setCopper>
}
     7e2:	nop
     7e4:	addq.l #4,sp
     7e6:	rts

000007e8 <eff1_draw>:

void eff1_draw()
{
     7e8:	       subq.l #4,sp
    UWORD *currentshape = eff1_data;
     7ea:	       move.l #13472,(sp)

    while (currentshape[0] != EFF1_END)
     7f0:	   ,-- bra.s 7fe <eff1_draw+0x16>
        currentshape = eff1_drawShape(currentshape);
     7f2:	,--|-> move.l (sp),-(sp)
     7f4:	|  |   jsr 810 <eff1_drawShape>
     7fa:	|  |   addq.l #4,sp
     7fc:	|  |   move.l d0,(sp)
    while (currentshape[0] != EFF1_END)
     7fe:	|  '-> movea.l (sp),a0
     800:	|      move.w (a0),d0
     802:	|      cmpi.w #323,d0
     806:	'----- bne.s 7f2 <eff1_draw+0xa>
}
     808:	       nop
     80a:	       nop
     80c:	       addq.l #4,sp
     80e:	       rts

00000810 <eff1_drawShape>:

UWORD *eff1_drawShape(UWORD *currentshape)
{

    switch( currentshape[0])
     810:	          movea.l 4(sp),a0
     814:	          move.w (a0),d0
     816:	          move.w d0,d0
     818:	          andi.l #65535,d0
     81e:	          cmpi.l #322,d0
     824:	      ,-- beq.s 830 <eff1_drawShape+0x20>
     826:	      |   cmpi.l #324,d0
     82c:	   ,--|-- beq.s 842 <eff1_drawShape+0x32>
     82e:	,--|--|-- bra.s 856 <eff1_drawShape+0x46>
    {
        case EFF1_PIXEL:
            return eff1_drawPixels(&currentshape[1]);
     830:	|  |  '-> move.l 4(sp),d0
     834:	|  |      addq.l #2,d0
     836:	|  |      move.l d0,-(sp)
     838:	|  |      jsr 858 <eff1_drawPixels>
     83e:	|  |      addq.l #4,sp
     840:	+--|----- bra.s 856 <eff1_drawShape+0x46>

        case EFF1_LINE:
            return eff1_drawLines(&currentshape[1]);
     842:	|  '----> move.l 4(sp),d0
     846:	|         addq.l #2,d0
     848:	|         move.l d0,-(sp)
     84a:	|         jsr 91e <eff1_drawLines>
     850:	|         addq.l #4,sp
     852:	+-------- bra.w 856 <eff1_drawShape+0x46>
    }
}
     856:	'-------> rts

00000858 <eff1_drawPixels>:

UWORD *eff1_drawPixels(UWORD *currentpixel)
{

    while (currentpixel[0] != EFF1_SHAPE_END)
     858:	   ,-- bra.s 884 <eff1_drawPixels+0x2c>
    {
        eff1_drawPixel(currentpixel[0], currentpixel[1]);
     85a:	,--|-> movea.l 4(sp),a0
     85e:	|  |   addq.l #2,a0
     860:	|  |   move.w (a0),d0
     862:	|  |   moveq #0,d1
     864:	|  |   move.w d0,d1
     866:	|  |   movea.l 4(sp),a0
     86a:	|  |   move.w (a0),d0
     86c:	|  |   move.w d0,d0
     86e:	|  |   andi.l #65535,d0
     874:	|  |   move.l d1,-(sp)
     876:	|  |   move.l d0,-(sp)
     878:	|  |   jsr 89a <eff1_drawPixel>
     87e:	|  |   addq.l #8,sp
        currentpixel += 2;
     880:	|  |   addq.l #4,4(sp)
    while (currentpixel[0] != EFF1_SHAPE_END)
     884:	|  '-> movea.l 4(sp),a0
     888:	|      move.w (a0),d0
     88a:	|      cmpi.w #321,d0
     88e:	'----- bne.s 85a <eff1_drawPixels+0x2>
    }

    return ++currentpixel;
     890:	       addq.l #2,4(sp)
     894:	       move.l 4(sp),d0
}
     898:	       rts

0000089a <eff1_drawPixel>:


void eff1_drawPixel(UWORD x, UWORD y)
{
     89a:	lea -16(sp),sp
     89e:	move.l d2,-(sp)
     8a0:	move.l 24(sp),d1
     8a4:	move.l 28(sp),d0
     8a8:	move.w d1,d1
     8aa:	move.w d1,8(sp)
     8ae:	move.w d0,d0
     8b0:	move.w d0,6(sp)

    UWORD lineoffset = EFF1_BPLWIDTH * y;
     8b4:	move.w 6(sp),d0
     8b8:	muls.w #40,d0
     8bc:	move.w d0,18(sp)
    UWORD xoffset = x / 8;
     8c0:	move.w 8(sp),d0
     8c4:	lsr.w #3,d0
     8c6:	move.w d0,16(sp)
    UWORD xshift = x - xoffset * 8;
     8ca:	move.w 16(sp),d0
     8ce:	lsl.w #3,d0
     8d0:	move.w 8(sp),d1
     8d4:	sub.w d0,d1
     8d6:	move.w d1,14(sp)

    UBYTE *pixelmemlocation = (UBYTE *)eff1_screenBuffer[1] + lineoffset + xoffset;
     8da:	move.l 3514 <eff1_screenBuffer+0x4>,d0
     8e0:	moveq #0,d2
     8e2:	move.w 18(sp),d2
     8e6:	moveq #0,d1
     8e8:	move.w 16(sp),d1
     8ec:	add.l d2,d1
     8ee:	move.l d0,d2
     8f0:	add.l d1,d2
     8f2:	move.l d2,10(sp)
    *pixelmemlocation = *pixelmemlocation | (0x80 >> xshift);
     8f6:	movea.l 10(sp),a0
     8fa:	move.b (a0),d0
     8fc:	move.b d0,d2
     8fe:	moveq #0,d0
     900:	move.w 14(sp),d0
     904:	moveq #127,d1
     906:	not.b d1
     908:	asr.l d0,d1
     90a:	move.l d1,d0
     90c:	or.b d2,d0
     90e:	movea.l 10(sp),a0
     912:	move.b d0,(a0)
}
     914:	nop
     916:	move.l (sp)+,d2
     918:	lea 16(sp),sp
     91c:	rts

0000091e <eff1_drawLines>:

UWORD *eff1_drawLines(UWORD *currentpixel)
{
     91e:	       subq.l #8,sp
    BOOL fill = FALSE;
     920:	       clr.w 6(sp)
    UWORD *target;

    if(currentpixel[0] == EFF1_FILL)
     924:	       movea.l 12(sp),a0
     928:	       move.w (a0),d0
     92a:	       cmpi.w #325,d0
     92e:	   ,-- bne.s 944 <eff1_drawLines+0x26>
    {
        fill = TRUE;
     930:	   |   move.w #1,6(sp)
        target = (UWORD *) eff1_scratchPad;
     936:	   |   move.l 3518 <eff1_scratchPad>,2(sp)
        currentpixel++;
     93e:	   |   addq.l #2,12(sp)
     942:	,--|-- bra.s 962 <eff1_drawLines+0x44>
    }
    else
    {
        target = (UWORD *) eff1_screenBuffer[1];
     944:	|  '-> move.l 3514 <eff1_screenBuffer+0x4>,2(sp)
    }

    while (currentpixel[2] != EFF1_SHAPE_END)
     94c:	+----- bra.s 962 <eff1_drawLines+0x44>
    {
        eff1_drawLine(&currentpixel[0], target);
     94e:	|  ,-> move.l 2(sp),-(sp)
     952:	|  |   move.l 16(sp),-(sp)
     956:	|  |   jsr 98a <eff1_drawLine>
     95c:	|  |   addq.l #8,sp
        currentpixel += 2;
     95e:	|  |   addq.l #4,12(sp)
    while (currentpixel[2] != EFF1_SHAPE_END)
     962:	'--|-> movea.l 12(sp),a0
     966:	   |   addq.l #4,a0
     968:	   |   move.w (a0),d0
     96a:	   |   cmpi.w #321,d0
     96e:	   '-- bne.s 94e <eff1_drawLines+0x30>
    }
    currentpixel += 3;
     970:	       addq.l #6,12(sp)

    if(fill == TRUE)
     974:	       cmpi.w #1,6(sp)
     97a:	   ,-- bne.s 982 <eff1_drawLines+0x64>
    {
        eff1_fill();
     97c:	   |   jsr bf6 <eff1_fill>
    }

    return currentpixel;
     982:	   '-> move.l 12(sp),d0
}
     986:	       addq.l #8,sp
     988:	       rts

0000098a <eff1_drawLine>:

void eff1_drawLine(UWORD *coords, UWORD *dst)
{
     98a:	             lea -32(sp),sp
     98e:	             move.l a6,-(sp)
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     990:	             move.l #14675968,18(sp)

    WORD bltcon0, bltcon1, bltsize, bltbmod, bltamod;
    WORD dmin, dmax, derr, offset;
    WORD bltapt;

    WORD x0 = *coords++;
     998:	             move.l 40(sp),d0
     99c:	             move.l d0,d1
     99e:	             addq.l #2,d1
     9a0:	             move.l d1,40(sp)
     9a4:	             movea.l d0,a0
     9a6:	             move.w (a0),d0
     9a8:	             move.w d0,28(sp)
    WORD y0 = *coords++;
     9ac:	             move.l 40(sp),d0
     9b0:	             move.l d0,d1
     9b2:	             addq.l #2,d1
     9b4:	             move.l d1,40(sp)
     9b8:	             movea.l d0,a0
     9ba:	             move.w (a0),d0
     9bc:	             move.w d0,26(sp)
    WORD x1 = *coords++;
     9c0:	             move.l 40(sp),d0
     9c4:	             move.l d0,d1
     9c6:	             addq.l #2,d1
     9c8:	             move.l d1,40(sp)
     9cc:	             movea.l d0,a0
     9ce:	             move.w (a0),d0
     9d0:	             move.w d0,24(sp)
    WORD y1 = *coords++;
     9d4:	             move.l 40(sp),d0
     9d8:	             move.l d0,d1
     9da:	             addq.l #2,d1
     9dc:	             move.l d1,40(sp)
     9e0:	             movea.l d0,a0
     9e2:	             move.w (a0),d0
     9e4:	             move.w d0,22(sp)

    if (y0 == y1)
     9e8:	             move.w 22(sp),d0
     9ec:	             cmp.w 26(sp),d0
     9f0:	,----------- beq.w bec <eff1_drawLine+0x262>
        return;

    if (y0 > y1)
     9f4:	|            move.w 22(sp),d1
     9f8:	|            cmp.w 26(sp),d1
     9fc:	|        ,-- bge.s a22 <eff1_drawLine+0x98>
    {
        eff1_swapr(x0, x1);
     9fe:	|        |   move.w 28(sp),d1
     a02:	|        |   move.w 24(sp),d0
     a06:	|        |   exg d1,d0
     a08:	|        |   move.w d1,28(sp)
     a0c:	|        |   move.w d0,24(sp)
        eff1_swapr(y0, y1);
     a10:	|        |   move.w 26(sp),d1
     a14:	|        |   move.w 22(sp),d0
     a18:	|        |   exg d1,d0
     a1a:	|        |   move.w d1,26(sp)
     a1e:	|        |   move.w d0,22(sp)
    }

    dmax = x1 - x0;
     a22:	|        '-> move.w 24(sp),d1
     a26:	|            move.w 28(sp),d0
     a2a:	|            sub.w d0,d1
     a2c:	|            move.w d1,30(sp)
    if (dmax < 0)
     a30:	|        ,-- bpl.s a3c <eff1_drawLine+0xb2>
        dmax = -dmax;
     a32:	|        |   move.w 30(sp),d0
     a36:	|        |   neg.w d0
     a38:	|        |   move.w d0,30(sp)

    dmin = y1 - y0;
     a3c:	|        '-> move.w 22(sp),d1
     a40:	|            move.w 26(sp),d0
     a44:	|            sub.w d0,d1
     a46:	|            move.w d1,32(sp)
    if (dmax >= dmin)
     a4a:	|            move.w 32(sp),d0
     a4e:	|            cmp.w 30(sp),d0
     a52:	|     ,----- bgt.s a6e <eff1_drawLine+0xe4>
    {
        if (x0 >= x1)
     a54:	|     |      move.w 24(sp),d1
     a58:	|     |      cmp.w 28(sp),d1
     a5c:	|     |  ,-- bgt.s a66 <eff1_drawLine+0xdc>
            bltcon1 = AUL | SUD | LINEMODE | ONEDOT;
     a5e:	|     |  |   move.w #23,34(sp)
     a64:	|  ,--|--|-- bra.s a98 <eff1_drawLine+0x10e>
        else
            bltcon1 = SUD | LINEMODE | ONEDOT;
     a66:	|  |  |  '-> move.w #19,34(sp)
     a6c:	|  +--|----- bra.s a98 <eff1_drawLine+0x10e>
    }
    else
    {
        if (x0 >= x1)
     a6e:	|  |  '----> move.w 24(sp),d0
     a72:	|  |         cmp.w 28(sp),d0
     a76:	|  |  ,----- bgt.s a80 <eff1_drawLine+0xf6>
            bltcon1 = SUL | LINEMODE | ONEDOT;
     a78:	|  |  |      move.w #11,34(sp)
     a7e:	|  |  |  ,-- bra.s a86 <eff1_drawLine+0xfc>
        else
            bltcon1 = LINEMODE | ONEDOT;
     a80:	|  |  '--|-> move.w #3,34(sp)
        eff1_swapr(dmax, dmin);
     a86:	|  |     '-> move.w 30(sp),d1
     a8a:	|  |         move.w 32(sp),d0
     a8e:	|  |         exg d1,d0
     a90:	|  |         move.w d1,30(sp)
     a94:	|  |         move.w d0,32(sp)
    }

    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     a98:	|  '-------> move.w 26(sp),d0
     a9c:	|            move.w d0,d1
     a9e:	|            muls.w #40,d1
     aa2:	|            move.w 28(sp),d0
     aa6:	|            asr.w #3,d0
     aa8:	|            add.w d1,d0
     aaa:	|            move.w d0,d1
     aac:	|            andi.w #-2,d1
     ab0:	|            move.w d1,16(sp)

    bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     ab4:	|            move.w 28(sp),d0
     ab8:	|            ext.l d0
     aba:	|            moveq #15,d1
     abc:	|            and.l d1,d0
     abe:	|            pea 4 <_start+0x4>
     ac2:	|            move.l d0,-(sp)
     ac4:	|            jsr 592 <rorw>
     aca:	|            addq.l #8,sp
     acc:	|            move.w d0,d1
     ace:	|            ori.w #2890,d1
     ad2:	|            move.w d1,14(sp)
    bltcon1 |= rorw(x0 & 15, 4);
     ad6:	|            move.w 28(sp),d0
     ada:	|            ext.l d0
     adc:	|            moveq #15,d1
     ade:	|            and.l d1,d0
     ae0:	|            pea 4 <_start+0x4>
     ae4:	|            move.l d0,-(sp)
     ae6:	|            jsr 592 <rorw>
     aec:	|            addq.l #8,sp
     aee:	|            or.w d0,34(sp)

    dmin <<= 1;
     af2:	|            move.w 32(sp),d0
     af6:	|            add.w d0,d0
     af8:	|            move.w d0,32(sp)
    derr = dmin - dmax;
     afc:	|            move.w 32(sp),d1
     b00:	|            move.w 30(sp),d0
     b04:	|            sub.w d0,d1
     b06:	|            move.w d1,12(sp)
    if (derr < 0)
     b0a:	|        ,-- bpl.s b12 <eff1_drawLine+0x188>
        bltcon1 |= SIGNFLAG;
     b0c:	|        |   ori.w #64,34(sp)

    bltamod = derr - dmax;
     b12:	|        '-> move.w 12(sp),d1
     b16:	|            move.w 30(sp),d0
     b1a:	|            sub.w d0,d1
     b1c:	|            move.w d1,10(sp)
    bltbmod = dmin;
     b20:	|            move.w 32(sp),8(sp)
    bltsize = (dmax << 6) + 66;
     b26:	|            move.w 30(sp),d0
     b2a:	|            lsl.w #6,d0
     b2c:	|            addi.w #66,d0
     b30:	|            move.w d0,6(sp)
    bltapt = derr;
     b34:	|            move.w 12(sp),4(sp)

    WaitBlit();
     b3a:	|            move.l 3532 <GfxBase>,d0
     b40:	|            movea.l d0,a6
     b42:	|            jsr -228(a6)

    custom->bltadat = 0x8000;
     b46:	|            movea.l 18(sp),a0
     b4a:	|            move.w #-32768,116(a0)
    custom->bltafwm = 0xffff;
     b50:	|            movea.l 18(sp),a0
     b54:	|            move.w #-1,68(a0)
    custom->bltalwm = 0xffff;
     b5a:	|            movea.l 18(sp),a0
     b5e:	|            move.w #-1,70(a0)
    custom->bltcmod = 40;
     b64:	|            movea.l 18(sp),a0
     b68:	|            move.w #40,96(a0)
    custom->bltdmod = 40;
     b6e:	|            movea.l 18(sp),a0
     b72:	|            move.w #40,102(a0)

    custom->bltcon0 = bltcon0;
     b78:	|            move.w 14(sp),d0
     b7c:	|            movea.l 18(sp),a0
     b80:	|            move.w d0,64(a0)
    custom->bltcon1 = bltcon1;
     b84:	|            move.w 34(sp),d0
     b88:	|            movea.l 18(sp),a0
     b8c:	|            move.w d0,66(a0)
    custom->bltapt = (void *)bltapt;
     b90:	|            movea.w 4(sp),a0
     b94:	|            move.l a0,d0
     b96:	|            movea.l 18(sp),a0
     b9a:	|            move.l d0,80(a0)
    custom->bltbmod = bltbmod;
     b9e:	|            move.w 8(sp),d0
     ba2:	|            movea.l 18(sp),a0
     ba6:	|            move.w d0,98(a0)
    custom->bltamod = bltamod;
     baa:	|            move.w 10(sp),d0
     bae:	|            movea.l 18(sp),a0
     bb2:	|            move.w d0,100(a0)
    custom->bltcpt = (UBYTE *)dst + offset;
     bb6:	|            movea.w 16(sp),a0
     bba:	|            move.l 44(sp),d0
     bbe:	|            add.l a0,d0
     bc0:	|            movea.l 18(sp),a0
     bc4:	|            move.l d0,72(a0)
    custom->bltdpt = (UBYTE *)dumpfirstpixel;
     bc8:	|            move.w 350e <dumpfirstpixel.0>,d0
     bce:	|            move.w d0,d0
     bd0:	|            andi.l #65535,d0
     bd6:	|            movea.l 18(sp),a0
     bda:	|            move.l d0,84(a0)
    custom->bltsize = bltsize;
     bde:	|            move.w 6(sp),d0
     be2:	|            movea.l 18(sp),a0
     be6:	|            move.w d0,88(a0)
     bea:	|        ,-- bra.s bee <eff1_drawLine+0x264>
        return;
     bec:	'--------|-> nop
}
     bee:	         '-> movea.l (sp)+,a6
     bf0:	             lea 32(sp),sp
     bf4:	             rts

00000bf6 <eff1_fill>:

void eff1_fill()
{
     bf6:	subq.l #4,sp
     bf8:	move.l a6,-(sp)
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     bfa:	move.l #14675968,4(sp)

    WaitBlit();
     c02:	move.l 3532 <GfxBase>,d0
     c08:	movea.l d0,a6
     c0a:	jsr -228(a6)

    custom->bltafwm = 0xffff;
     c0e:	movea.l 4(sp),a0
     c12:	move.w #-1,68(a0)
    custom->bltalwm = 0xffff;
     c18:	movea.l 4(sp),a0
     c1c:	move.w #-1,70(a0)
    custom->bltamod = 0;
     c22:	movea.l 4(sp),a0
     c26:	move.w #0,100(a0)
    custom->bltdmod = 0;
     c2c:	movea.l 4(sp),a0
     c30:	move.w #0,102(a0)
    custom->bltcon0 = 0x9f0;
     c36:	movea.l 4(sp),a0
     c3a:	move.w #2544,64(a0)
    custom->bltcon1 = 0xa;
     c40:	movea.l 4(sp),a0
     c44:	move.w #10,66(a0)
    custom->bltapt = (APTR) eff1_scratchPad+EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     c4a:	move.l 3518 <eff1_scratchPad>,d0
     c50:	addi.l #10238,d0
     c56:	movea.l 4(sp),a0
     c5a:	move.l d0,80(a0)
    custom->bltdpt = (APTR) eff1_screenBuffer[1] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     c5e:	move.l 3514 <eff1_screenBuffer+0x4>,d0
     c64:	addi.l #10238,d0
     c6a:	movea.l 4(sp),a0
     c6e:	move.l d0,84(a0)
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     c72:	movea.l 4(sp),a0
     c76:	move.w #16404,88(a0)
}
     c7c:	nop
     c7e:	movea.l (sp)+,a6
     c80:	addq.l #4,sp
     c82:	rts

00000c84 <eff1_checkScreen>:

void eff1_checkScreen()
{
    if (!sup_checkMemory(eff1_screenBuffer[0]))
     c84:	    move.l 3510 <eff1_screenBuffer>,d0
     c8a:	    move.l d0,-(sp)
     c8c:	    jsr 10cc <sup_checkMemory>
     c92:	    addq.l #4,sp
     c94:	    tst.w d0
     c96:	,-- bne.s ca6 <eff1_checkScreen+0x22>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     c98:	|   pea 1276 <PutChar+0x5c>
     c9e:	|   jsr ce4 <KPrintF>
     ca4:	|   addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_screenBuffer[1]))
     ca6:	'-> move.l 3514 <eff1_screenBuffer+0x4>,d0
     cac:	    move.l d0,-(sp)
     cae:	    jsr 10cc <sup_checkMemory>
     cb4:	    addq.l #4,sp
     cb6:	    tst.w d0
     cb8:	,-- bne.s cc8 <eff1_checkScreen+0x44>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer2");
     cba:	|   pea 12af <PutChar+0x95>
     cc0:	|   jsr ce4 <KPrintF>
     cc6:	|   addq.l #4,sp
    }
}
     cc8:	'-> nop
     cca:	    rts

00000ccc <controlDemo>:

#include "controlDemo.h"
#include "effect1.h"

void controlDemo() {
    KPrintF("Control Demo started!\n");
     ccc:	pea 12e8 <PutChar+0xce>
     cd2:	jsr ce4 <KPrintF>
     cd8:	addq.l #4,sp
    eff1_run();
     cda:	jsr 5ba <eff1_run>
     ce0:	nop
     ce2:	rts

00000ce4 <KPrintF>:
void KPrintF(const char* fmt, ...) {
     ce4:	       lea -128(sp),sp
     ce8:	       movem.l a2-a3/a6,-(sp)
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
     cec:	       move.w f0ff60 <amiga.c.1a16882c+0xf06c16>,d0
     cf2:	       cmpi.w #20153,d0
     cf6:	   ,-- beq.s d1a <KPrintF+0x36>
     cf8:	   |   cmpi.w #-24562,d0
     cfc:	   +-- beq.s d1a <KPrintF+0x36>
		RawDoFmt((CONST_STRPTR)fmt, vl, KPutCharX, 0);
     cfe:	   |   movea.l 3536 <SysBase>,a6
     d04:	   |   movea.l 144(sp),a0
     d08:	   |   lea 148(sp),a1
     d0c:	   |   lea 120c <KPutCharX>,a2
     d12:	   |   suba.l a3,a3
     d14:	   |   jsr -522(a6)
}
     d18:	,--|-- bra.s d44 <KPrintF+0x60>
		RawDoFmt((CONST_STRPTR)fmt, vl, PutChar, temp);
     d1a:	|  '-> movea.l 3536 <SysBase>,a6
     d20:	|      movea.l 144(sp),a0
     d24:	|      lea 148(sp),a1
     d28:	|      lea 121a <PutChar>,a2
     d2e:	|      lea 12(sp),a3
     d32:	|      jsr -522(a6)
		UaeDbgLog(86, temp);
     d36:	|      move.l a3,-(sp)
     d38:	|      pea 56 <_start+0x56>
     d3c:	|      jsr f0ff60 <amiga.c.1a16882c+0xf06c16>
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
     d42:	|      addq.l #8,sp
}
     d44:	'----> movem.l (sp)+,a2-a3/a6
     d48:	       lea 128(sp),sp
     d4c:	       rts

00000d4e <warpmode>:

void warpmode(int on) { // bool
     d4e:	          subq.l #8,sp
	long(*UaeConf)(long mode, int index, const char* param, int param_len, char* outbuf, int outbuf_len);
	UaeConf = (long(*)(long, int, const char*, int, char*, int))0xf0ff60;
     d50:	          move.l #15794016,4(sp)
	if(*((UWORD *)UaeConf) == 0x4eb9 || *((UWORD *)UaeConf) == 0xa00e) {
     d58:	          movea.l 4(sp),a0
     d5c:	          move.w (a0),d0
     d5e:	          cmpi.w #20153,d0
     d62:	      ,-- beq.s d72 <warpmode+0x24>
     d64:	      |   movea.l 4(sp),a0
     d68:	      |   move.w (a0),d0
     d6a:	      |   cmpi.w #-24562,d0
     d6e:	,-----|-- bne.w e76 <warpmode+0x128>
		char outbuf;
		UaeConf(82, -1, on ? "cpu_speed max" : "cpu_speed real", 0, &outbuf, 1);
     d72:	|     '-> tst.l 12(sp)
     d76:	|  ,----- beq.s d80 <warpmode+0x32>
     d78:	|  |      move.l #4863,d0
     d7e:	|  |  ,-- bra.s d86 <warpmode+0x38>
     d80:	|  '--|-> move.l #4877,d0
     d86:	|     '-> pea 1 <_start+0x1>
     d8a:	|         move.l sp,d1
     d8c:	|         addq.l #7,d1
     d8e:	|         move.l d1,-(sp)
     d90:	|         clr.l -(sp)
     d92:	|         move.l d0,-(sp)
     d94:	|         pea ffffffff <amiga.c.1a16882c+0xffff6cb5>
     d98:	|         pea 52 <_start+0x52>
     d9c:	|         movea.l 28(sp),a0
     da0:	|         jsr (a0)
     da2:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
     da6:	|         tst.l 12(sp)
     daa:	|  ,----- beq.s db4 <warpmode+0x66>
     dac:	|  |      move.l #4892,d0
     db2:	|  |  ,-- bra.s dba <warpmode+0x6c>
     db4:	|  '--|-> move.l #4914,d0
     dba:	|     '-> pea 1 <_start+0x1>
     dbe:	|         move.l sp,d1
     dc0:	|         addq.l #7,d1
     dc2:	|         move.l d1,-(sp)
     dc4:	|         clr.l -(sp)
     dc6:	|         move.l d0,-(sp)
     dc8:	|         pea ffffffff <amiga.c.1a16882c+0xffff6cb5>
     dcc:	|         pea 52 <_start+0x52>
     dd0:	|         movea.l 28(sp),a0
     dd4:	|         jsr (a0)
     dd6:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
     dda:	|         tst.l 12(sp)
     dde:	|  ,----- beq.s de8 <warpmode+0x9a>
     de0:	|  |      move.l #4935,d0
     de6:	|  |  ,-- bra.s dee <warpmode+0xa0>
     de8:	|  '--|-> move.l #4964,d0
     dee:	|     '-> pea 1 <_start+0x1>
     df2:	|         move.l sp,d1
     df4:	|         addq.l #7,d1
     df6:	|         move.l d1,-(sp)
     df8:	|         clr.l -(sp)
     dfa:	|         move.l d0,-(sp)
     dfc:	|         pea ffffffff <amiga.c.1a16882c+0xffff6cb5>
     e00:	|         pea 52 <_start+0x52>
     e04:	|         movea.l 28(sp),a0
     e08:	|         jsr (a0)
     e0a:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
     e0e:	|         tst.l 12(sp)
     e12:	|  ,----- beq.s e1c <warpmode+0xce>
     e14:	|  |      move.l #4992,d0
     e1a:	|  |  ,-- bra.s e22 <warpmode+0xd4>
     e1c:	|  '--|-> move.l #5018,d0
     e22:	|     '-> pea 1 <_start+0x1>
     e26:	|         move.l sp,d1
     e28:	|         addq.l #7,d1
     e2a:	|         move.l d1,-(sp)
     e2c:	|         clr.l -(sp)
     e2e:	|         move.l d0,-(sp)
     e30:	|         pea ffffffff <amiga.c.1a16882c+0xffff6cb5>
     e34:	|         pea 52 <_start+0x52>
     e38:	|         movea.l 28(sp),a0
     e3c:	|         jsr (a0)
     e3e:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
     e42:	|         tst.l 12(sp)
     e46:	|  ,----- beq.s e50 <warpmode+0x102>
     e48:	|  |      move.l #5043,d0
     e4e:	|  |  ,-- bra.s e56 <warpmode+0x108>
     e50:	|  '--|-> move.l #5053,d0
     e56:	|     '-> pea 1 <_start+0x1>
     e5a:	|         move.l sp,d1
     e5c:	|         addq.l #7,d1
     e5e:	|         move.l d1,-(sp)
     e60:	|         clr.l -(sp)
     e62:	|         move.l d0,-(sp)
     e64:	|         pea ffffffff <amiga.c.1a16882c+0xffff6cb5>
     e68:	|         pea 52 <_start+0x52>
     e6c:	|         movea.l 28(sp),a0
     e70:	|         jsr (a0)
     e72:	|         lea 24(sp),sp
	}
}
     e76:	'-------> nop
     e78:	          addq.l #8,sp
     e7a:	          rts

00000e7c <debug_cmd>:

static void debug_cmd(unsigned int arg1, unsigned int arg2, unsigned int arg3, unsigned int arg4) {
     e7c:	       subq.l #4,sp
	long(*UaeLib)(unsigned int arg0, unsigned int arg1, unsigned int arg2, unsigned int arg3, unsigned int arg4);
	UaeLib = (long(*)(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int))0xf0ff60;
     e7e:	       move.l #15794016,(sp)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
     e84:	       movea.l (sp),a0
     e86:	       move.w (a0),d0
     e88:	       cmpi.w #20153,d0
     e8c:	   ,-- beq.s e98 <debug_cmd+0x1c>
     e8e:	   |   movea.l (sp),a0
     e90:	   |   move.w (a0),d0
     e92:	   |   cmpi.w #-24562,d0
     e96:	,--|-- bne.s eb6 <debug_cmd+0x3a>
		UaeLib(88, arg1, arg2, arg3, arg4);
     e98:	|  '-> move.l 20(sp),-(sp)
     e9c:	|      move.l 20(sp),-(sp)
     ea0:	|      move.l 20(sp),-(sp)
     ea4:	|      move.l 20(sp),-(sp)
     ea8:	|      pea 58 <_start+0x58>
     eac:	|      movea.l 20(sp),a0
     eb0:	|      jsr (a0)
     eb2:	|      lea 20(sp),sp
	}
}
     eb6:	'----> nop
     eb8:	       addq.l #4,sp
     eba:	       rts

00000ebc <debug_start_idle>:
	debug_cmd(barto_cmd_text, (((unsigned int)left) << 16) | ((unsigned int)top), (unsigned int)text, color);
}

// profiler
void debug_start_idle() {
	debug_cmd(barto_cmd_set_idle, 1, 0, 0);
     ebc:	clr.l -(sp)
     ebe:	clr.l -(sp)
     ec0:	pea 1 <_start+0x1>
     ec4:	pea 5 <_start+0x5>
     ec8:	jsr e7c <debug_cmd>
     ece:	lea 16(sp),sp
}
     ed2:	nop
     ed4:	rts

00000ed6 <debug_stop_idle>:

void debug_stop_idle() {
	debug_cmd(barto_cmd_set_idle, 0, 0, 0);
     ed6:	clr.l -(sp)
     ed8:	clr.l -(sp)
     eda:	clr.l -(sp)
     edc:	pea 5 <_start+0x5>
     ee0:	jsr e7c <debug_cmd>
     ee6:	lea 16(sp),sp
}
     eea:	nop
     eec:	rts

00000eee <my_strncpy>:

// gfx debugger
static void my_strncpy(char* destination, const char* source, unsigned long num) {
     eee:	       move.l d2,-(sp)
	while(*source && --num > 0)
     ef0:	   ,-- bra.s f12 <my_strncpy+0x24>
		*destination++ = *source++;
     ef2:	,--|-> move.l 12(sp),d1
     ef6:	|  |   move.l d1,d0
     ef8:	|  |   addq.l #1,d0
     efa:	|  |   move.l d0,12(sp)
     efe:	|  |   move.l 8(sp),d0
     f02:	|  |   move.l d0,d2
     f04:	|  |   addq.l #1,d2
     f06:	|  |   move.l d2,8(sp)
     f0a:	|  |   movea.l d1,a0
     f0c:	|  |   move.b (a0),d1
     f0e:	|  |   movea.l d0,a0
     f10:	|  |   move.b d1,(a0)
	while(*source && --num > 0)
     f12:	|  '-> movea.l 12(sp),a0
     f16:	|      move.b (a0),d0
     f18:	|  ,-- beq.s f20 <my_strncpy+0x32>
     f1a:	|  |   subq.l #1,16(sp)
     f1e:	'--|-- bne.s ef2 <my_strncpy+0x4>
	*destination = '\0';
     f20:	   '-> movea.l 8(sp),a0
     f24:	       clr.b (a0)
}
     f26:	       nop
     f28:	       move.l (sp)+,d2
     f2a:	       rts

00000f2c <debug_register_bitmap>:

void debug_register_bitmap(const void* addr, const char* name, short width, short height, short numPlanes, unsigned short flags) {
     f2c:	    lea -60(sp),sp
     f30:	    movea.l 72(sp),a1
     f34:	    movea.l 76(sp),a0
     f38:	    move.l 80(sp),d1
     f3c:	    move.l 84(sp),d0
     f40:	    movea.w a1,a1
     f42:	    move.w a1,8(sp)
     f46:	    movea.w a0,a0
     f48:	    move.w a0,6(sp)
     f4c:	    move.w d1,d1
     f4e:	    move.w d1,4(sp)
     f52:	    move.w d0,d0
     f54:	    move.w d0,2(sp)
	struct debug_resource resource = {
     f58:	    lea 10(sp),a0
     f5c:	    clr.l (a0)
     f5e:	    addq.l #4,a0
     f60:	    clr.l (a0)
     f62:	    addq.l #4,a0
     f64:	    clr.l (a0)
     f66:	    addq.l #4,a0
     f68:	    clr.l (a0)
     f6a:	    addq.l #4,a0
     f6c:	    clr.l (a0)
     f6e:	    addq.l #4,a0
     f70:	    clr.l (a0)
     f72:	    addq.l #4,a0
     f74:	    clr.l (a0)
     f76:	    addq.l #4,a0
     f78:	    clr.l (a0)
     f7a:	    addq.l #4,a0
     f7c:	    clr.l (a0)
     f7e:	    addq.l #4,a0
     f80:	    clr.l (a0)
     f82:	    addq.l #4,a0
     f84:	    clr.l (a0)
     f86:	    addq.l #4,a0
     f88:	    clr.l (a0)
     f8a:	    addq.l #4,a0
     f8c:	    clr.w (a0)
     f8e:	    addq.l #2,a0
		.address = (unsigned int)addr,
     f90:	    move.l 64(sp),d0
	struct debug_resource resource = {
     f94:	    move.l d0,10(sp)
		.size = width / 8 * height * numPlanes,
     f98:	    move.w 8(sp),d0
     f9c:	,-- bpl.s fa0 <debug_register_bitmap+0x74>
     f9e:	|   addq.w #7,d0
     fa0:	'-> asr.w #3,d0
     fa2:	    movea.w d0,a0
     fa4:	    movea.w 6(sp),a1
     fa8:	    move.l a1,-(sp)
     faa:	    move.l a0,-(sp)
     fac:	    jsr 11ea <__mulsi3>
     fb2:	    addq.l #8,sp
     fb4:	    movea.w 4(sp),a0
     fb8:	    move.l a0,-(sp)
     fba:	    move.l d0,-(sp)
     fbc:	    jsr 11ea <__mulsi3>
     fc2:	    addq.l #8,sp
	struct debug_resource resource = {
     fc4:	    move.l d0,14(sp)
     fc8:	    move.w 2(sp),52(sp)
     fce:	    move.w 8(sp),54(sp)
     fd4:	    move.w 6(sp),56(sp)
     fda:	    move.w 4(sp),58(sp)
		.type = debug_resource_type_bitmap,
		.flags = flags,
		.bitmap = { width, height, numPlanes }
	};

	if (flags & debug_resource_bitmap_masked)
     fe0:	    moveq #0,d0
     fe2:	    move.w 2(sp),d0
     fe6:	    moveq #2,d1
     fe8:	    and.l d1,d0
     fea:	,-- beq.s ff6 <debug_register_bitmap+0xca>
		resource.size *= 2;
     fec:	|   move.l 14(sp),d0
     ff0:	|   add.l d0,d0
     ff2:	|   move.l d0,14(sp)

	my_strncpy(resource.name, name, sizeof(resource.name));
     ff6:	'-> pea 20 <_start+0x20>
     ffa:	    move.l 72(sp),-(sp)
     ffe:	    lea 18(sp),a0
    1002:	    move.l a0,d0
    1004:	    addq.l #8,d0
    1006:	    move.l d0,-(sp)
    1008:	    jsr eee <my_strncpy>
    100e:	    lea 12(sp),sp
	debug_cmd(barto_cmd_register_resource, (unsigned int)&resource, 0, 0);
    1012:	    lea 10(sp),a0
    1016:	    clr.l -(sp)
    1018:	    clr.l -(sp)
    101a:	    move.l a0,-(sp)
    101c:	    pea 4 <_start+0x4>
    1020:	    jsr e7c <debug_cmd>
    1026:	    lea 16(sp),sp
}
    102a:	    nop
    102c:	    lea 60(sp),sp
    1030:	    rts

00001032 <sup_allocVec>:
#include <hardware/intbits.h>

#include "gcc8_c.h"
#include "amiga.h"

APTR sup_allocVec( ULONG bytesize, ULONG requirements ) {
    1032:	    lea -24(sp),sp
    1036:	    move.l a6,-(sp)
    ULONG *retval = AllocMem( bytesize+12, requirements );
    1038:	    moveq #12,d0
    103a:	    add.l 32(sp),d0
    103e:	    move.l d0,24(sp)
    1042:	    move.l 36(sp),20(sp)
    1048:	    move.l 3536 <SysBase>,d0
    104e:	    movea.l d0,a6
    1050:	    move.l 24(sp),d0
    1054:	    move.l 20(sp),d1
    1058:	    jsr -198(a6)
    105c:	    move.l d0,16(sp)
    1060:	    move.l 16(sp),d0
    1064:	    move.l d0,12(sp)


    if( retval == 0) {
    1068:	,-- bne.s 1092 <sup_allocVec+0x60>
        KPrintF("sup_AllocVec: Allocation of ram failed. Reboot recommended\n", 40);
    106a:	|   pea 28 <_start+0x28>
    106e:	|   pea 13c8 <PutChar+0x1ae>
    1074:	|   jsr ce4 <KPrintF>
    107a:	|   addq.l #8,sp
        Exit(1);
    107c:	|   moveq #1,d0
    107e:	|   move.l d0,8(sp)
    1082:	|   move.l 352e <DOSBase>,d0
    1088:	|   movea.l d0,a6
    108a:	|   move.l 8(sp),d1
    108e:	|   jsr -144(a6)
    }

    retval[0] = 0xDEADBEEF;
    1092:	'-> movea.l 12(sp),a0
    1096:	    move.l #-559038737,(a0)
    retval[1] = bytesize;
    109c:	    movea.l 12(sp),a0
    10a0:	    addq.l #4,a0
    10a2:	    move.l 32(sp),(a0)
    retval += 2;
    10a6:	    addq.l #8,12(sp)

    ULONG *endmarker = (ULONG *) ( (UBYTE *) retval + bytesize);
    10aa:	    move.l 12(sp),d0
    10ae:	    add.l 32(sp),d0
    10b2:	    move.l d0,4(sp)
    *endmarker = 0xBEEFDEAD;
    10b6:	    movea.l 4(sp),a0
    10ba:	    move.l #-1091576147,(a0)

    return retval;
    10c0:	    move.l 12(sp),d0
}
    10c4:	    movea.l (sp)+,a6
    10c6:	    lea 24(sp),sp
    10ca:	    rts

000010cc <sup_checkMemory>:

BOOL sup_checkMemory( APTR memptr)  {
    10cc:	       subq.l #8,sp
    memptr -= 8;
    10ce:	       subq.l #8,12(sp)
    ULONG *memory = memptr;
    10d2:	       move.l 12(sp),4(sp)

    if(*memory != 0xDEADBEEF) {
    10d8:	       movea.l 4(sp),a0
    10dc:	       move.l (a0),d0
    10de:	       cmpi.l #-559038737,d0
    10e4:	   ,-- beq.s 10ea <sup_checkMemory+0x1e>
        return FALSE;
    10e6:	   |   clr.w d0
    10e8:	,--|-- bra.s 1110 <sup_checkMemory+0x44>
    }
    ULONG length = memory[1];
    10ea:	|  '-> movea.l 4(sp),a0
    10ee:	|      move.l 4(a0),(sp)
    memory += length/4 + 2;
    10f2:	|      moveq #-4,d0
    10f4:	|      and.l (sp),d0
    10f6:	|      addq.l #8,d0
    10f8:	|      add.l d0,4(sp)
    if(*memory != 0xBEEFDEAD) {
    10fc:	|      movea.l 4(sp),a0
    1100:	|      move.l (a0),d0
    1102:	|      cmpi.l #-1091576147,d0
    1108:	|  ,-- beq.s 110e <sup_checkMemory+0x42>
        return FALSE;
    110a:	|  |   clr.w d0
    110c:	+--|-- bra.s 1110 <sup_checkMemory+0x44>
    }

    return TRUE;
    110e:	|  '-> moveq #1,d0
}
    1110:	'----> addq.l #8,sp
    1112:	       rts

00001114 <sup_waitVBL>:

//vblank begins at vpos 312 hpos 1 and ends at vpos 25 hpos 1
//vsync begins at line 2 hpos 132 and ends at vpos 5 hpos 18
void sup_waitVBL() {
    1114:	       subq.l #8,sp
	debug_start_idle();
    1116:	       jsr ebc <debug_start_idle>
	while (1) {
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    111c:	   ,-> movea.l #14675972,a0
    1122:	   |   move.l (a0),d0
    1124:	   |   move.l d0,(sp)
		vpos&=0x1ff00;
    1126:	   |   move.l (sp),d0
    1128:	   |   andi.l #130816,d0
    112e:	   |   move.l d0,(sp)
		if (vpos!=(311<<8))
    1130:	   |   move.l (sp),d0
    1132:	   |   cmpi.l #79616,d0
    1138:	   '-- beq.s 111c <sup_waitVBL+0x8>
			break;
	}
	while (1) {
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    113a:	,----> movea.l #14675972,a0
    1140:	|      move.l (a0),d0
    1142:	|      move.l d0,4(sp)
		vpos&=0x1ff00;
    1146:	|      move.l 4(sp),d0
    114a:	|      andi.l #130816,d0
    1150:	|      move.l d0,4(sp)
		if (vpos==(311<<8))
    1154:	|      move.l 4(sp),d0
    1158:	|      cmpi.l #79616,d0
    115e:	|  ,-- beq.s 1162 <sup_waitVBL+0x4e>
	while (1) {
    1160:	'--|-- bra.s 113a <sup_waitVBL+0x26>
			break;
    1162:	   '-> nop
	}
	debug_stop_idle();
    1164:	       jsr ed6 <debug_stop_idle>
}
    116a:	       nop
    116c:	       addq.l #8,sp
    116e:	       rts

00001170 <sup_fillLong>:

void sup_fillLong( ULONG *target, ULONG pattern, ULONG lines,
                                            ULONG linelength, ULONG mod ) {
    1170:	             subq.l #8,sp
  for( ULONG i=0;i<lines; i++) {
    1172:	             clr.l 4(sp)
    1176:	   ,-------- bra.s 11a8 <sup_fillLong+0x38>
    for( ULONG i2=0;i2<linelength;i2++)
    1178:	,--|-------> clr.l (sp)
    117a:	|  |     ,-- bra.s 1190 <sup_fillLong+0x20>
      *target++ = pattern;
    117c:	|  |  ,--|-> move.l 12(sp),d0
    1180:	|  |  |  |   move.l d0,d1
    1182:	|  |  |  |   addq.l #4,d1
    1184:	|  |  |  |   move.l d1,12(sp)
    1188:	|  |  |  |   movea.l d0,a0
    118a:	|  |  |  |   move.l 16(sp),(a0)
    for( ULONG i2=0;i2<linelength;i2++)
    118e:	|  |  |  |   addq.l #1,(sp)
    1190:	|  |  |  '-> move.l (sp),d0
    1192:	|  |  |      cmp.l 24(sp),d0
    1196:	|  |  '----- bcs.s 117c <sup_fillLong+0xc>
    target += mod;
    1198:	|  |         move.l 28(sp),d0
    119c:	|  |         add.l d0,d0
    119e:	|  |         add.l d0,d0
    11a0:	|  |         add.l d0,12(sp)
  for( ULONG i=0;i<lines; i++) {
    11a4:	|  |         addq.l #1,4(sp)
    11a8:	|  '-------> move.l 4(sp),d1
    11ac:	|            cmp.l 20(sp),d1
    11b0:	'----------- bcs.s 1178 <sup_fillLong+0x8>
  }
}
    11b2:	             nop
    11b4:	             nop
    11b6:	             addq.l #8,sp
    11b8:	             rts

000011ba <SupervisorGetVBR>:
	__asm__ volatile(".short 0x4e7a, 0x0801"); // movec.l vbr, d0
    11ba:	.short 0x4e7a
    11bc:	btst #115,d1

000011c0 <interruptHandler>:
static __attribute__((interrupt)) void interruptHandler() {
    11c0:	move.l a0,-(sp)
    11c2:	move.l d0,-(sp)
	custom->intreq=(1<<INTB_VERTB); custom->intreq=(1<<INTB_VERTB); //reset vbl req. twice for a4000 bug.
    11c4:	movea.l 353c <custom>,a0
    11ca:	move.w #32,156(a0)
    11d0:	move.w #32,156(a0)
	frameCounter++;
    11d6:	move.w 353a <frameCounter>,d0
    11dc:	addq.w #1,d0
    11de:	move.w d0,353a <frameCounter>
}
    11e4:	move.l (sp)+,d0
    11e6:	movea.l (sp)+,a0
    11e8:	rte

000011ea <__mulsi3>:
	.section .text.__mulsi3,"ax",@progbits
	.type __mulsi3, function
	.globl	__mulsi3
__mulsi3:
	.cfi_startproc
	movew	sp@(4), d0	/* x0 -> d0 */
    11ea:	move.w 4(sp),d0
	muluw	sp@(10), d0	/* x0*y1 */
    11ee:	mulu.w 10(sp),d0
	movew	sp@(6), d1	/* x1 -> d1 */
    11f2:	move.w 6(sp),d1
	muluw	sp@(8), d1	/* x1*y0 */
    11f6:	mulu.w 8(sp),d1
	addw	d1, d0
    11fa:	add.w d1,d0
	swap	d0
    11fc:	swap d0
	clrw	d0
    11fe:	clr.w d0
	movew	sp@(6), d1	/* x1 -> d1 */
    1200:	move.w 6(sp),d1
	muluw	sp@(10), d1	/* x1*y1 */
    1204:	mulu.w 10(sp),d1
	addl	d1, d0
    1208:	add.l d1,d0
	rts
    120a:	rts

0000120c <KPutCharX>:
	.type KPutCharX, function
	.globl	KPutCharX

KPutCharX:
	.cfi_startproc
    move.l  a6, -(sp)
    120c:	move.l a6,-(sp)
	.cfi_adjust_cfa_offset 4
    move.l  4.w, a6
    120e:	movea.l 4 <_start+0x4>,a6
    jsr     -0x204(a6)
    1212:	jsr -516(a6)
    move.l (sp)+, a6
    1216:	movea.l (sp)+,a6
	.cfi_adjust_cfa_offset -4
    rts
    1218:	rts

0000121a <PutChar>:
	.type PutChar, function
	.globl	PutChar

PutChar:
	.cfi_startproc
	move.b d0, (a3)+
    121a:	move.b d0,(a3)+
	rts
    121c:	rts
