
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
       2:	       move.l #13303,d0
       8:	       subi.l #13303,d0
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
      22:	|  |   lea 33f7 <__fini_array_end>,a0
      28:	|  |   movea.l (0,a1,a0.l),a0
      2c:	|  |   jsr (a0)
	for (i = 0; i < count; i++)
      2e:	|  |   addq.l #1,4(sp)
      32:	|  '-> move.l 4(sp),d0
      36:	|      cmp.l (sp),d0
      38:	'----- bcs.s 18 <_start+0x18>

	count = __init_array_end - __init_array_start;
      3a:	       move.l #13303,d0
      40:	       subi.l #13303,d0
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
      5a:	|  |   lea 33f7 <__fini_array_end>,a0
      60:	|  |   movea.l (0,a1,a0.l),a0
      64:	|  |   jsr (a0)
	for (i = 0; i < count; i++)
      66:	|  |   addq.l #1,4(sp)
      6a:	|  '-> move.l 4(sp),d0
      6e:	|      cmp.l (sp),d0
      70:	'----- bcs.s 50 <_start+0x50>

	main();
      72:	       jsr aa2 <main>

	// call dtors
	count = __fini_array_end - __fini_array_start;
      78:	       move.l #13303,d0
      7e:	       subi.l #13303,d0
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
      9a:	|  |   lea 33f7 <__fini_array_end>,a0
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

000000b8 <rorw>:
__attribute__((always_inline)) inline short MouseRight() { return !((*(volatile UWORD *)0xdff016) & (1 << 10)); }

#define eff1_swapr(a, b) \
  asm ("exg %0,%1" : "+r" (a), "+r" (b))

static inline short rorw(short val, short count) {
      b8:	subq.l #4,sp
      ba:	move.l 8(sp),d1
      be:	move.l 12(sp),d0
      c2:	move.w d1,d1
      c4:	move.w d1,2(sp)
      c8:	move.w d0,d0
      ca:	move.w d0,(sp)
  asm("ror.w %[count],%[val]"
      cc:	move.w (sp),d1
      ce:	move.w 2(sp),d0
      d2:	ror.w d1,d0
      d4:	move.w d0,2(sp)
      : [val] "+d" (val)
      : [count] "dI" (count));
  return val;
      d8:	move.w 2(sp),d0
}
      dc:	addq.l #4,sp
      de:	rts

000000e0 <eff1_run>:
UWORD eff1_lineCount;

void eff1_run()
{

    KPrintF("Effect001 started!\n");
      e0:	    pea 1184 <PutChar+0x4>
      e6:	    jsr c7a <KPrintF>
      ec:	    addq.l #4,sp
    eff1_initDisplay();
      ee:	    jsr fc <eff1_initDisplay>

    while (1)
    {
        eff1_loop();
      f4:	,-> jsr 20a <eff1_loop>
      fa:	'-- bra.s f4 <eff1_run+0x14>

000000fc <eff1_initDisplay>:
    eff1_cleanUp();
}

void eff1_initDisplay()
{
    eff1_screenBuffer[0] = eff1_initScreenBuffer(0x0);
      fc:	clr.l -(sp)
      fe:	jsr 192 <eff1_initScreenBuffer>
     104:	addq.l #4,sp
     106:	move.l d0,3462 <eff1_screenBuffer>
    eff1_screenBuffer[1] = eff1_initScreenBuffer(0x0);
     10c:	clr.l -(sp)
     10e:	jsr 192 <eff1_initScreenBuffer>
     114:	addq.l #4,sp
     116:	move.l d0,3466 <eff1_screenBuffer+0x4>
    eff1_dumpyard = eff1_initScreenBuffer(0x0);
     11c:	clr.l -(sp)
     11e:	jsr 192 <eff1_initScreenBuffer>
     124:	addq.l #4,sp
     126:	move.l d0,346a <eff1_dumpyard>
    eff1_linedrawbuffer = eff1_initScreenBuffer(0x0);
     12c:	clr.l -(sp)
     12e:	jsr 192 <eff1_initScreenBuffer>
     134:	addq.l #4,sp
     136:	move.l d0,346e <eff1_linedrawbuffer>


    debug_register_bitmap(eff1_screenBuffer[0], "screenbuffer1.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     13c:	move.l 3462 <eff1_screenBuffer>,d0
     142:	clr.l -(sp)
     144:	pea 1 <_start+0x1>
     148:	pea 100 <eff1_initDisplay+0x4>
     14c:	pea 140 <eff1_initDisplay+0x44>
     150:	pea 1198 <PutChar+0x18>
     156:	move.l d0,-(sp)
     158:	jsr ec2 <debug_register_bitmap>
     15e:	lea 24(sp),sp
    debug_register_bitmap(eff1_screenBuffer[1], "screenbuffer2.bpl", EFF1_BPLWIDTH * 8, EFF1_BPLHEIGHT, 1, 0);
     162:	move.l 3466 <eff1_screenBuffer+0x4>,d0
     168:	clr.l -(sp)
     16a:	pea 1 <_start+0x1>
     16e:	pea 100 <eff1_initDisplay+0x4>
     172:	pea 140 <eff1_initDisplay+0x44>
     176:	pea 11aa <PutChar+0x2a>
     17c:	move.l d0,-(sp)
     17e:	jsr ec2 <debug_register_bitmap>
     184:	lea 24(sp),sp

    eff1_setCopper();
     188:	jsr 1c8 <eff1_setCopper>
}
     18e:	nop
     190:	rts

00000192 <eff1_initScreenBuffer>:

ULONG *eff1_initScreenBuffer(ULONG pattern)
{
     192:	subq.l #4,sp
    ULONG *screenbuffer = sup_allocVec(EFF1_BPLSIZE * EFF1_BPLDEPTH, MEMF_CHIP);
     194:	pea 2 <_start+0x2>
     198:	pea 2800 <effect1.c.57192aef+0x1353>
     19c:	jsr fc8 <sup_allocVec>
     1a2:	addq.l #8,sp
     1a4:	move.l d0,(sp)

    sup_fillLong((ULONG *)screenbuffer, pattern, EFF1_BPLHEIGHT * EFF1_BPLDEPTH, EFF1_BPLWIDTH / 4, 0);
     1a6:	clr.l -(sp)
     1a8:	pea a <_start+0xa>
     1ac:	pea 100 <eff1_initDisplay+0x4>
     1b0:	move.l 20(sp),-(sp)
     1b4:	move.l 16(sp),-(sp)
     1b8:	jsr 1106 <sup_fillLong>
     1be:	lea 20(sp),sp

    return screenbuffer;
     1c2:	move.l (sp),d0
}
     1c4:	addq.l #4,sp
     1c6:	rts

000001c8 <eff1_setCopper>:

void eff1_setCopper()
{
     1c8:	subq.l #8,sp
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     1ca:	move.l #14675968,4(sp)
    UWORD highword = (ULONG)eff1_screenBuffer[1] >> 16;
     1d2:	move.l 3466 <eff1_screenBuffer+0x4>,d0
     1d8:	clr.w d0
     1da:	swap d0
     1dc:	move.w d0,2(sp)
    UWORD lowword = (ULONG)eff1_screenBuffer[1] & 0xffff;
     1e0:	move.l 3466 <eff1_screenBuffer+0x4>,d0
     1e6:	move.w d0,(sp)

    eff1_copperList[BPL1PTH_COPPER_OFFSET] = highword;
     1e8:	move.w 2(sp),3440 <eff1_copperList+0x6>
    eff1_copperList[BPL1PTL_COPPER_OFFSET] = lowword;
     1f0:	move.w (sp),3444 <eff1_copperList+0xa>
    custom->cop1lc = (ULONG)eff1_copperList;
     1f6:	move.l #13370,d0
     1fc:	movea.l 4(sp),a0
     200:	move.l d0,128(a0)
}
     204:	nop
     206:	addq.l #8,sp
     208:	rts

0000020a <eff1_loop>:
    120,120,150,200
};

void eff1_loop()
{
    sup_waitVBL();
     20a:	jsr 10aa <sup_waitVBL>
    eff1_clear();
     210:	jsr 23a <eff1_clear>
    eff1_draw();
     216:	jsr 2c8 <eff1_draw>
    eff1_checkScreen();
     21c:	jsr 760 <eff1_checkScreen>
    eff1_swapbuffer();
     222:	jsr 2be <eff1_swapbuffer>
    KPrintF("Effect001 loop!\n");
     228:	pea 11bc <PutChar+0x3c>
     22e:	jsr c7a <KPrintF>
     234:	addq.l #4,sp
}
     236:	nop
     238:	rts

0000023a <eff1_clear>:

void eff1_clear()
{
    eff1_clearRegion( (UWORD *) eff1_screenBuffer[1]);
     23a:	move.l 3466 <eff1_screenBuffer+0x4>,d0
     240:	move.l d0,-(sp)
     242:	jsr 24e <eff1_clearRegion>
     248:	addq.l #4,sp
}
     24a:	nop
     24c:	rts

0000024e <eff1_clearRegion>:

void eff1_clearRegion( UWORD *cleartarget)
{
     24e:	subq.l #4,sp
     250:	move.l a6,-(sp)
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     252:	move.l #14675968,4(sp)
    WaitBlit();
     25a:	move.l 3d18 <GfxBase>,d0
     260:	movea.l d0,a6
     262:	jsr -228(a6)

    custom->bltadat = 0x0000;
     266:	movea.l 4(sp),a0
     26a:	move.w #0,116(a0)
    custom->bltafwm = 0xffff;
     270:	movea.l 4(sp),a0
     274:	move.w #-1,68(a0)
    custom->bltalwm = 0xffff;
     27a:	movea.l 4(sp),a0
     27e:	move.w #-1,70(a0)
    custom->bltdmod = 0;
     284:	movea.l 4(sp),a0
     288:	move.w #0,102(a0)

    custom->bltcon0 = 0x1f0;
     28e:	movea.l 4(sp),a0
     292:	move.w #496,64(a0)
    custom->bltcon1 = 0;
     298:	movea.l 4(sp),a0
     29c:	move.w #0,66(a0)

    custom->bltdpt = cleartarget;
     2a2:	movea.l 4(sp),a0
     2a6:	move.l 12(sp),84(a0)
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     2ac:	movea.l 4(sp),a0
     2b0:	move.w #16404,88(a0)
}
     2b6:	nop
     2b8:	movea.l (sp)+,a6
     2ba:	addq.l #4,sp
     2bc:	rts

000002be <eff1_swapbuffer>:
{
    // ULONG tmp = (ULONG)eff1_screenBuffer[0];
    // eff1_screenBuffer[0] = eff1_screenBuffer[1];
    // eff1_screenBuffer[1] = (ULONG *)tmp;

    eff1_setCopper();
     2be:	jsr 1c8 <eff1_setCopper>
}
     2c4:	nop
     2c6:	rts

000002c8 <eff1_draw>:

void eff1_draw()
{
     2c8:	       subq.l #8,sp
    UWORD *currentshape = eff1_data;
     2ca:	       move.l #13304,4(sp)
    eff1_lineCount = 0;
     2d2:	       clr.w 3d0a <eff1_lineCount>

    while (currentshape[0] != EFF1_END)
     2d8:	   ,-- bra.s 2ea <eff1_draw+0x22>
    {
        currentshape = eff1_prepareShape( currentshape);
     2da:	,--|-> move.l 4(sp),-(sp)
     2de:	|  |   jsr 340 <eff1_prepareShape>
     2e4:	|  |   addq.l #4,sp
     2e6:	|  |   move.l d0,4(sp)
    while (currentshape[0] != EFF1_END)
     2ea:	|  '-> movea.l 4(sp),a0
     2ee:	|      move.w (a0),d0
     2f0:	|      cmpi.w #323,d0
     2f4:	'----- bne.s 2da <eff1_draw+0x12>
    }

    eff1_prepareLineBlit();
     2f6:	       jsr 3d0 <eff1_prepareLineBlit>
    for(int i=0; i<eff1_lineCount;i++)
     2fc:	       clr.l (sp)
     2fe:	   ,-- bra.s 322 <eff1_draw+0x5a>
    {
        eff1_blitLine( &eff1_lineBlits[i] );
     300:	,--|-> move.l (sp),d1
     302:	|  |   move.l d1,d0
     304:	|  |   add.l d0,d0
     306:	|  |   add.l d1,d0
     308:	|  |   add.l d0,d0
     30a:	|  |   add.l d0,d0
     30c:	|  |   sub.l d1,d0
     30e:	|  |   add.l d0,d0
     310:	|  |   addi.l #13426,d0
     316:	|  |   move.l d0,-(sp)
     318:	|  |   jsr 634 <eff1_blitLine>
     31e:	|  |   addq.l #4,sp
    for(int i=0; i<eff1_lineCount;i++)
     320:	|  |   addq.l #1,(sp)
     322:	|  '-> move.w 3d0a <eff1_lineCount>,d0
     328:	|      move.w d0,d0
     32a:	|      andi.l #65535,d0
     330:	|      cmp.l (sp),d0
     332:	'----- bgt.s 300 <eff1_draw+0x38>
    }

    eff1_fill();
     334:	       jsr 6d2 <eff1_fill>
}
     33a:	       nop
     33c:	       addq.l #8,sp
     33e:	       rts

00000340 <eff1_prepareShape>:

UWORD *eff1_prepareShape(UWORD *currentshape)
{

    switch( currentshape[0])
     340:	    movea.l 4(sp),a0
     344:	    move.w (a0),d0
     346:	    move.w d0,d0
     348:	    andi.l #65535,d0
     34e:	    cmpi.l #324,d0
     354:	,-- bne.s 36a <eff1_prepareShape+0x2a>
    {
        case EFF1_LINE:
            return eff1_prepareLines(&currentshape[1]);
     356:	|   move.l 4(sp),d0
     35a:	|   addq.l #2,d0
     35c:	|   move.l d0,-(sp)
     35e:	|   jsr 36c <eff1_prepareLines>
     364:	|   addq.l #4,sp
     366:	+-- bra.w 36a <eff1_prepareShape+0x2a>
    }
}
     36a:	'-> rts

0000036c <eff1_prepareLines>:

UWORD *eff1_prepareLines(UWORD *currentpixel)
{
    while (currentpixel[2] != EFF1_SHAPE_END)
     36c:	   ,-- bra.s 3b8 <eff1_prepareLines+0x4c>
    {
        eff1_prepareLine(&currentpixel[0], (UWORD *) eff1_screenBuffer[1], &eff1_lineBlits[eff1_lineCount]);
     36e:	,--|-> move.w 3d0a <eff1_lineCount>,d0
     374:	|  |   moveq #0,d1
     376:	|  |   move.w d0,d1
     378:	|  |   move.l d1,d0
     37a:	|  |   add.l d0,d0
     37c:	|  |   add.l d1,d0
     37e:	|  |   add.l d0,d0
     380:	|  |   add.l d0,d0
     382:	|  |   sub.l d1,d0
     384:	|  |   add.l d0,d0
     386:	|  |   move.l d0,d1
     388:	|  |   addi.l #13426,d1
     38e:	|  |   move.l 3466 <eff1_screenBuffer+0x4>,d0
     394:	|  |   move.l d1,-(sp)
     396:	|  |   move.l d0,-(sp)
     398:	|  |   move.l 12(sp),-(sp)
     39c:	|  |   jsr 422 <eff1_prepareLine>
     3a2:	|  |   lea 12(sp),sp
        eff1_lineCount++;
     3a6:	|  |   move.w 3d0a <eff1_lineCount>,d0
     3ac:	|  |   addq.w #1,d0
     3ae:	|  |   move.w d0,3d0a <eff1_lineCount>
        currentpixel += 2;
     3b4:	|  |   addq.l #4,4(sp)
    while (currentpixel[2] != EFF1_SHAPE_END)
     3b8:	|  '-> movea.l 4(sp),a0
     3bc:	|      addq.l #4,a0
     3be:	|      move.w (a0),d0
     3c0:	|      cmpi.w #321,d0
     3c4:	'----- bne.s 36e <eff1_prepareLines+0x2>
    }
    currentpixel += 3;
     3c6:	       addq.l #6,4(sp)

    return currentpixel;
     3ca:	       move.l 4(sp),d0
}
     3ce:	       rts

000003d0 <eff1_prepareLineBlit>:

/* Must be run the before the fist line is blit and again if the blitter has been used for something else than eff1_blitLine */
void eff1_prepareLineBlit() {
     3d0:	subq.l #4,sp
     3d2:	move.l a6,-(sp)
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     3d4:	move.l #14675968,4(sp)

    WaitBlit();
     3dc:	move.l 3d18 <GfxBase>,d0
     3e2:	movea.l d0,a6
     3e4:	jsr -228(a6)

    custom->bltadat = 0x8000;
     3e8:	movea.l 4(sp),a0
     3ec:	move.w #-32768,116(a0)
    custom->bltafwm = 0xffff;
     3f2:	movea.l 4(sp),a0
     3f6:	move.w #-1,68(a0)
    custom->bltalwm = 0xffff;
     3fc:	movea.l 4(sp),a0
     400:	move.w #-1,70(a0)
    custom->bltcmod = 40;
     406:	movea.l 4(sp),a0
     40a:	move.w #40,96(a0)
    custom->bltdmod = 40;
     410:	movea.l 4(sp),a0
     414:	move.w #40,102(a0)
}
     41a:	nop
     41c:	movea.l (sp)+,a6
     41e:	addq.l #4,sp
     420:	rts

00000422 <eff1_prepareLine>:

void eff1_prepareLine(UWORD *coords, UWORD *dst, struct eff1_lineBlit *currentLine)
{
     422:	             lea -16(sp),sp

    WORD dmin, dmax, derr, offset;

    WORD x0 = *coords++;
     426:	             move.l 20(sp),d0
     42a:	             move.l d0,d1
     42c:	             addq.l #2,d1
     42e:	             move.l d1,20(sp)
     432:	             movea.l d0,a0
     434:	             move.w (a0),d0
     436:	             move.w d0,10(sp)
    WORD y0 = *coords++;
     43a:	             move.l 20(sp),d0
     43e:	             move.l d0,d1
     440:	             addq.l #2,d1
     442:	             move.l d1,20(sp)
     446:	             movea.l d0,a0
     448:	             move.w (a0),d0
     44a:	             move.w d0,8(sp)
    WORD x1 = *coords++;
     44e:	             move.l 20(sp),d0
     452:	             move.l d0,d1
     454:	             addq.l #2,d1
     456:	             move.l d1,20(sp)
     45a:	             movea.l d0,a0
     45c:	             move.w (a0),d0
     45e:	             move.w d0,6(sp)
    WORD y1 = *coords++;
     462:	             move.l 20(sp),d0
     466:	             move.l d0,d1
     468:	             addq.l #2,d1
     46a:	             move.l d1,20(sp)
     46e:	             movea.l d0,a0
     470:	             move.w (a0),d0
     472:	             move.w d0,4(sp)

    if (y0 == y1)
     476:	             move.w 4(sp),d0
     47a:	             cmp.w 8(sp),d0
     47e:	,----------- beq.w 62c <eff1_prepareLine+0x20a>
        return;

    if (y0 > y1)
     482:	|            move.w 4(sp),d1
     486:	|            cmp.w 8(sp),d1
     48a:	|        ,-- bge.s 4b0 <eff1_prepareLine+0x8e>
    {
        eff1_swapr(x0, x1);
     48c:	|        |   move.w 10(sp),d1
     490:	|        |   move.w 6(sp),d0
     494:	|        |   exg d1,d0
     496:	|        |   move.w d1,10(sp)
     49a:	|        |   move.w d0,6(sp)
        eff1_swapr(y0, y1);
     49e:	|        |   move.w 8(sp),d1
     4a2:	|        |   move.w 4(sp),d0
     4a6:	|        |   exg d1,d0
     4a8:	|        |   move.w d1,8(sp)
     4ac:	|        |   move.w d0,4(sp)
    }

    dmax = x1 - x0;
     4b0:	|        '-> move.w 6(sp),d1
     4b4:	|            move.w 10(sp),d0
     4b8:	|            sub.w d0,d1
     4ba:	|            move.w d1,12(sp)
    if (dmax < 0)
     4be:	|        ,-- bpl.s 4ca <eff1_prepareLine+0xa8>
        dmax = -dmax;
     4c0:	|        |   move.w 12(sp),d0
     4c4:	|        |   neg.w d0
     4c6:	|        |   move.w d0,12(sp)

    dmin = y1 - y0;
     4ca:	|        '-> move.w 4(sp),d1
     4ce:	|            move.w 8(sp),d0
     4d2:	|            sub.w d0,d1
     4d4:	|            move.w d1,14(sp)
    if (dmax >= dmin)
     4d8:	|            move.w 14(sp),d0
     4dc:	|            cmp.w 12(sp),d0
     4e0:	|     ,----- bgt.s 504 <eff1_prepareLine+0xe2>
    {
        if (x0 >= x1)
     4e2:	|     |      move.w 6(sp),d1
     4e6:	|     |      cmp.w 10(sp),d1
     4ea:	|     |  ,-- bgt.s 4f8 <eff1_prepareLine+0xd6>
            currentLine->bltcon1 = AUL | SUD | LINEMODE | ONEDOT;
     4ec:	|     |  |   movea.l 28(sp),a0
     4f0:	|     |  |   move.w #23,2(a0)
     4f6:	|  ,--|--|-- bra.s 536 <eff1_prepareLine+0x114>
        else
            currentLine->bltcon1 = SUD | LINEMODE | ONEDOT;
     4f8:	|  |  |  '-> movea.l 28(sp),a0
     4fc:	|  |  |      move.w #19,2(a0)
     502:	|  +--|----- bra.s 536 <eff1_prepareLine+0x114>
    }
    else
    {
        if (x0 >= x1)
     504:	|  |  '----> move.w 6(sp),d0
     508:	|  |         cmp.w 10(sp),d0
     50c:	|  |  ,----- bgt.s 51a <eff1_prepareLine+0xf8>
            currentLine->bltcon1 = SUL | LINEMODE | ONEDOT;
     50e:	|  |  |      movea.l 28(sp),a0
     512:	|  |  |      move.w #11,2(a0)
     518:	|  |  |  ,-- bra.s 524 <eff1_prepareLine+0x102>
        else
            currentLine->bltcon1 = LINEMODE | ONEDOT;
     51a:	|  |  '--|-> movea.l 28(sp),a0
     51e:	|  |     |   move.w #3,2(a0)
        eff1_swapr(dmax, dmin);
     524:	|  |     '-> move.w 12(sp),d1
     528:	|  |         move.w 14(sp),d0
     52c:	|  |         exg d1,d0
     52e:	|  |         move.w d1,12(sp)
     532:	|  |         move.w d0,14(sp)
    }

    offset = y0*EFF1_BPLWIDTH + (x0 >> 3) & ~1;
     536:	|  '-------> move.w 8(sp),d0
     53a:	|            move.w d0,d1
     53c:	|            muls.w #40,d1
     540:	|            move.w 10(sp),d0
     544:	|            asr.w #3,d0
     546:	|            add.w d1,d0
     548:	|            move.w d0,d1
     54a:	|            andi.w #-2,d1
     54e:	|            move.w d1,2(sp)

    currentLine->bltcon0 = rorw(x0 & 15, 4) | BC0F_LINE_EOR;
     552:	|            move.w 10(sp),d0
     556:	|            ext.l d0
     558:	|            moveq #15,d1
     55a:	|            and.l d1,d0
     55c:	|            pea 4 <_start+0x4>
     560:	|            move.l d0,-(sp)
     562:	|            jsr b8 <rorw>
     568:	|            addq.l #8,sp
     56a:	|            ori.w #2890,d0
     56e:	|            movea.l 28(sp),a0
     572:	|            move.w d0,(a0)
    currentLine->bltcon1 |= rorw(x0 & 15, 4);
     574:	|            move.w 10(sp),d0
     578:	|            ext.l d0
     57a:	|            moveq #15,d1
     57c:	|            and.l d1,d0
     57e:	|            pea 4 <_start+0x4>
     582:	|            move.l d0,-(sp)
     584:	|            jsr b8 <rorw>
     58a:	|            addq.l #8,sp
     58c:	|            move.w d0,d1
     58e:	|            movea.l 28(sp),a0
     592:	|            move.w 2(a0),d0
     596:	|            or.w d1,d0
     598:	|            movea.l 28(sp),a0
     59c:	|            move.w d0,2(a0)

    dmin <<= 1;
     5a0:	|            move.w 14(sp),d0
     5a4:	|            add.w d0,d0
     5a6:	|            move.w d0,14(sp)
    derr = dmin - dmax;
     5aa:	|            move.w 14(sp),d1
     5ae:	|            move.w 12(sp),d0
     5b2:	|            sub.w d0,d1
     5b4:	|            move.w d1,(sp)
    if (derr < 0)
     5b6:	|        ,-- bpl.s 5cc <eff1_prepareLine+0x1aa>
        currentLine->bltcon1 |= SIGNFLAG;
     5b8:	|        |   movea.l 28(sp),a0
     5bc:	|        |   move.w 2(a0),d0
     5c0:	|        |   ori.w #64,d0
     5c4:	|        |   movea.l 28(sp),a0
     5c8:	|        |   move.w d0,2(a0)

    currentLine->bltamod = derr - dmax;
     5cc:	|        '-> move.w (sp),d1
     5ce:	|            move.w 12(sp),d0
     5d2:	|            sub.w d0,d1
     5d4:	|            movea.l 28(sp),a0
     5d8:	|            move.w d1,8(a0)
    currentLine->bltbmod = dmin;
     5dc:	|            move.w 14(sp),d0
     5e0:	|            movea.l 28(sp),a0
     5e4:	|            move.w d0,10(a0)
    currentLine->bltsize = (dmax << 6) + 66;
     5e8:	|            move.w 12(sp),d0
     5ec:	|            lsl.w #6,d0
     5ee:	|            addi.w #66,d0
     5f2:	|            movea.l 28(sp),a0
     5f6:	|            move.w d0,20(a0)
    currentLine->bltapt = derr;
     5fa:	|            movea.w (sp),a1
     5fc:	|            movea.l 28(sp),a0
     600:	|            move.l a1,4(a0)
    currentLine->bltcpt = (APTR) dst + offset;
     604:	|            movea.w 2(sp),a0
     608:	|            move.l 24(sp),d0
     60c:	|            add.l a0,d0
     60e:	|            movea.l 28(sp),a0
     612:	|            move.l d0,12(a0)
    currentLine->bltdpt = (APTR) eff1_dumpyard + offset;
     616:	|            move.l 346a <eff1_dumpyard>,d0
     61c:	|            movea.w 2(sp),a0
     620:	|            add.l a0,d0
     622:	|            movea.l 28(sp),a0
     626:	|            move.l d0,16(a0)
     62a:	|        ,-- bra.s 62e <eff1_prepareLine+0x20c>
        return;
     62c:	'--------|-> nop
}
     62e:	         '-> lea 16(sp),sp
     632:	             rts

00000634 <eff1_blitLine>:

/* If this routine fails horribly you might not have run eff1_prepareblitline. */
void eff1_blitLine( struct eff1_lineBlit *currentLine)
{
     634:	subq.l #4,sp
     636:	move.l a6,-(sp)
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     638:	move.l #14675968,4(sp)

    WaitBlit();
     640:	move.l 3d18 <GfxBase>,d0
     646:	movea.l d0,a6
     648:	jsr -228(a6)

    custom->bltcon0 = currentLine->bltcon0;
     64c:	movea.l 12(sp),a0
     650:	move.w (a0),d0
     652:	movea.l 4(sp),a0
     656:	move.w d0,64(a0)
    custom->bltcon1 = currentLine->bltcon1;
     65a:	movea.l 12(sp),a0
     65e:	move.w 2(a0),d0
     662:	movea.l 4(sp),a0
     666:	move.w d0,66(a0)
    custom->bltapt = (void *)currentLine->bltapt;
     66a:	movea.l 12(sp),a0
     66e:	move.l 4(a0),d0
     672:	movea.l 4(sp),a0
     676:	move.l d0,80(a0)
    custom->bltbmod = currentLine->bltbmod;
     67a:	movea.l 12(sp),a0
     67e:	move.w 10(a0),d0
     682:	movea.l 4(sp),a0
     686:	move.w d0,98(a0)
    custom->bltamod = currentLine->bltamod;
     68a:	movea.l 12(sp),a0
     68e:	move.w 8(a0),d0
     692:	movea.l 4(sp),a0
     696:	move.w d0,100(a0)
    custom->bltcpt = currentLine->bltcpt;
     69a:	movea.l 12(sp),a0
     69e:	move.l 12(a0),d0
     6a2:	movea.l 4(sp),a0
     6a6:	move.l d0,72(a0)
    custom->bltdpt = currentLine->bltdpt;
     6aa:	movea.l 12(sp),a0
     6ae:	move.l 16(a0),d0
     6b2:	movea.l 4(sp),a0
     6b6:	move.l d0,84(a0)
    custom->bltsize = currentLine->bltsize;
     6ba:	movea.l 12(sp),a0
     6be:	move.w 20(a0),d0
     6c2:	movea.l 4(sp),a0
     6c6:	move.w d0,88(a0)
}
     6ca:	nop
     6cc:	movea.l (sp)+,a6
     6ce:	addq.l #4,sp
     6d0:	rts

000006d2 <eff1_fill>:

void eff1_fill()
{
     6d2:	subq.l #4,sp
     6d4:	move.l a6,-(sp)
    volatile struct Custom *custom = (struct Custom *)0xdff000;
     6d6:	move.l #14675968,4(sp)

    WaitBlit();
     6de:	move.l 3d18 <GfxBase>,d0
     6e4:	movea.l d0,a6
     6e6:	jsr -228(a6)

    custom->bltafwm = 0xffff;
     6ea:	movea.l 4(sp),a0
     6ee:	move.w #-1,68(a0)
    custom->bltalwm = 0xffff;
     6f4:	movea.l 4(sp),a0
     6f8:	move.w #-1,70(a0)
    custom->bltamod = 0;
     6fe:	movea.l 4(sp),a0
     702:	move.w #0,100(a0)
    custom->bltdmod = 0;
     708:	movea.l 4(sp),a0
     70c:	move.w #0,102(a0)
    custom->bltcon0 = 0x9f0;
     712:	movea.l 4(sp),a0
     716:	move.w #2544,64(a0)
    custom->bltcon1 = 0xa;
     71c:	movea.l 4(sp),a0
     720:	move.w #10,66(a0)
    custom->bltapt = (APTR) eff1_screenBuffer[1] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     726:	move.l 3466 <eff1_screenBuffer+0x4>,d0
     72c:	addi.l #10238,d0
     732:	movea.l 4(sp),a0
     736:	move.l d0,80(a0)
    custom->bltdpt = (APTR) eff1_screenBuffer[1] +EFF1_BPLWIDTH*EFF1_BPLHEIGHT-2;
     73a:	move.l 3466 <eff1_screenBuffer+0x4>,d0
     740:	addi.l #10238,d0
     746:	movea.l 4(sp),a0
     74a:	move.l d0,84(a0)
    custom->bltsize = (EFF1_BPLHEIGHT<<6)+(EFF1_BPLWIDTH/2);
     74e:	movea.l 4(sp),a0
     752:	move.w #16404,88(a0)
}
     758:	nop
     75a:	movea.l (sp)+,a6
     75c:	addq.l #4,sp
     75e:	rts

00000760 <eff1_checkScreen>:

void eff1_checkScreen()
{
    if (!sup_checkMemory(eff1_screenBuffer[0]))
     760:	    move.l 3462 <eff1_screenBuffer>,d0
     766:	    move.l d0,-(sp)
     768:	    jsr 1062 <sup_checkMemory>
     76e:	    addq.l #4,sp
     770:	    tst.w d0
     772:	,-- bne.s 782 <eff1_checkScreen+0x22>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer1");
     774:	|   pea 11cd <PutChar+0x4d>
     77a:	|   jsr c7a <KPrintF>
     780:	|   addq.l #4,sp
    }
    if (!sup_checkMemory(eff1_screenBuffer[1]))
     782:	'-> move.l 3466 <eff1_screenBuffer+0x4>,d0
     788:	    move.l d0,-(sp)
     78a:	    jsr 1062 <sup_checkMemory>
     790:	    addq.l #4,sp
     792:	    tst.w d0
     794:	,-- bne.s 7a4 <eff1_checkScreen+0x44>
    {
        KPrintF("sup_checkMemory: Memory corruption on eff1_screenBuffer2");
     796:	|   pea 1206 <PutChar+0x86>
     79c:	|   jsr c7a <KPrintF>
     7a2:	|   addq.l #4,sp
    }
}
     7a4:	'-> nop
     7a6:	    rts

000007a8 <SupervisorGetVBR>:
static APTR SystemIrq;

struct View *ActiView;

static __attribute__((interrupt)) void SupervisorGetVBR() {
	__asm__ volatile(".short 0x4e7a, 0x0801"); // movec.l vbr, d0
     7a8:	.short 0x4e7a
     7aa:	btst #113,d1
}
     7ae:	rte

000007b0 <GetVBR>:

static APTR GetVBR(void) {
     7b0:	    lea -12(sp),sp
     7b4:	    move.l a6,-(sp)
     7b6:	    move.l d7,-(sp)
	APTR vbr = 0;
     7b8:	    clr.l 16(sp)
	if (SysBase->AttnFlags & AFF_68010)
     7bc:	    movea.l 3d0c <SysBase>,a0
     7c2:	    move.w 296(a0),d0
     7c6:	    move.w d0,d0
     7c8:	    andi.l #65535,d0
     7ce:	    moveq #1,d1
     7d0:	    and.l d1,d0
     7d2:	,-- beq.s 7fc <GetVBR+0x4c>
		vbr = (APTR)Supervisor((ULONG (*)())SupervisorGetVBR);
     7d4:	|   move.l #1960,12(sp)
     7dc:	|   move.l 3d0c <SysBase>,d0
     7e2:	|   movea.l d0,a6
     7e4:	|   move.l 12(sp),d7
     7e8:	|   exg d7,a5
     7ea:	|   jsr -30(a6)
     7ee:	|   exg d7,a5
     7f0:	|   move.l d0,8(sp)
     7f4:	|   move.l 8(sp),d0
     7f8:	|   move.l d0,16(sp)

	return vbr;
     7fc:	'-> move.l 16(sp),d0
}
     800:	    move.l (sp)+,d7
     802:	    movea.l (sp)+,a6
     804:	    lea 12(sp),sp
     808:	    rts

0000080a <SetInterruptHandler>:

void SetInterruptHandler(APTR interrupt) {
	*(volatile APTR*)(((UBYTE*)VBR)+0x6c) = interrupt;
     80a:	movea.l 3d22 <VBR>,a0
     810:	lea 108(a0),a0
     814:	move.l 4(sp),(a0)
}
     818:	nop
     81a:	rts

0000081c <GetInterruptHandler>:

APTR GetInterruptHandler() {
	return *(volatile APTR*)(((UBYTE*)VBR)+0x6c);
     81c:	movea.l 3d22 <VBR>,a0
     822:	move.l 108(a0),d0
}
     826:	rts

00000828 <TakeSystem>:
	UWORD tst=*(volatile UWORD*)&custom->dmaconr; //for compatiblity a1000
	(void)tst;
	while (*(volatile UWORD*)&custom->dmaconr&(1<<14)) {} //blitter busy wait
}

void TakeSystem() {
     828:	       subq.l #8,sp
     82a:	       move.l a6,-(sp)
	Forbid();
     82c:	       move.l 3d0c <SysBase>,d0
     832:	       movea.l d0,a6
     834:	       jsr -132(a6)
	//Save current interrupts and DMA settings so we can restore them upon exit.
	SystemADKCON=custom->adkconr;
     838:	       movea.l 3d10 <custom>,a0
     83e:	       move.w 16(a0),d0
     842:	       move.w d0,3d20 <SystemADKCON>
	SystemInts=custom->intenar;
     848:	       movea.l 3d10 <custom>,a0
     84e:	       move.w 28(a0),d0
     852:	       move.w d0,3d1c <SystemInts>
	SystemDMA=custom->dmaconr;
     858:	       movea.l 3d10 <custom>,a0
     85e:	       move.w 2(a0),d0
     862:	       move.w d0,3d1e <SystemDMA>
	ActiView=GfxBase->ActiView; //store current view
     868:	       movea.l 3d18 <GfxBase>,a0
     86e:	       move.l 34(a0),d0
     872:	       move.l d0,3d2a <ActiView>

	LoadView(0);
     878:	       clr.l 4(sp)
     87c:	       move.l 3d18 <GfxBase>,d0
     882:	       movea.l d0,a6
     884:	       movea.l 4(sp),a1
     888:	       jsr -222(a6)
	WaitTOF();
     88c:	       move.l 3d18 <GfxBase>,d0
     892:	       movea.l d0,a6
     894:	       jsr -270(a6)
	WaitTOF();
     898:	       move.l 3d18 <GfxBase>,d0
     89e:	       movea.l d0,a6
     8a0:	       jsr -270(a6)

	sup_waitVBL();
     8a4:	       jsr 10aa <sup_waitVBL>
	sup_waitVBL();
     8aa:	       jsr 10aa <sup_waitVBL>

	OwnBlitter();
     8b0:	       move.l 3d18 <GfxBase>,d0
     8b6:	       movea.l d0,a6
     8b8:	       jsr -456(a6)
	WaitBlit();
     8bc:	       move.l 3d18 <GfxBase>,d0
     8c2:	       movea.l d0,a6
     8c4:	       jsr -228(a6)
	Disable();
     8c8:	       move.l 3d0c <SysBase>,d0
     8ce:	       movea.l d0,a6
     8d0:	       jsr -120(a6)

	custom->intena=0x7fff;//disable all interrupts
     8d4:	       movea.l 3d10 <custom>,a0
     8da:	       move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
     8e0:	       movea.l 3d10 <custom>,a0
     8e6:	       move.w #32767,156(a0)

	custom->dmacon=0x7fff;//Clear all DMA channels
     8ec:	       movea.l 3d10 <custom>,a0
     8f2:	       move.w #32767,150(a0)

	//set all colors black
	for(int a=0;a<32;a++)
     8f8:	       clr.l 8(sp)
     8fc:	   ,-- bra.s 91a <TakeSystem+0xf2>
		custom->color[a]=0;
     8fe:	,--|-> movea.l 3d10 <custom>,a0
     904:	|  |   move.l 8(sp),d0
     908:	|  |   addi.l #192,d0
     90e:	|  |   add.l d0,d0
     910:	|  |   move.w #0,(0,a0,d0.l)
	for(int a=0;a<32;a++)
     916:	|  |   addq.l #1,8(sp)
     91a:	|  '-> moveq #31,d0
     91c:	|      cmp.l 8(sp),d0
     920:	'----- bge.s 8fe <TakeSystem+0xd6>

	sup_waitVBL();
     922:	       jsr 10aa <sup_waitVBL>
	sup_waitVBL();
     928:	       jsr 10aa <sup_waitVBL>

	VBR=GetVBR();
     92e:	       jsr 7b0 <GetVBR>
     934:	       move.l d0,3d22 <VBR>
	SystemIrq=GetInterruptHandler(); //store interrupt register
     93a:	       jsr 81c <GetInterruptHandler>
     940:	       move.l d0,3d26 <SystemIrq>
}
     946:	       nop
     948:	       movea.l (sp)+,a6
     94a:	       addq.l #8,sp
     94c:	       rts

0000094e <FreeSystem>:

void FreeSystem() {
     94e:	subq.l #4,sp
     950:	move.l a6,-(sp)
	sup_waitVBL();
     952:	jsr 10aa <sup_waitVBL>
	WaitBlit();
     958:	move.l 3d18 <GfxBase>,d0
     95e:	movea.l d0,a6
     960:	jsr -228(a6)
	custom->intena=0x7fff;//disable all interrupts
     964:	movea.l 3d10 <custom>,a0
     96a:	move.w #32767,154(a0)
	custom->intreq=0x7fff;//Clear any interrupts that were pending
     970:	movea.l 3d10 <custom>,a0
     976:	move.w #32767,156(a0)
	custom->dmacon=0x7fff;//Clear all DMA channels
     97c:	movea.l 3d10 <custom>,a0
     982:	move.w #32767,150(a0)

	//restore interrupts
	SetInterruptHandler(SystemIrq);
     988:	move.l 3d26 <SystemIrq>,d0
     98e:	move.l d0,-(sp)
     990:	jsr 80a <SetInterruptHandler>
     996:	addq.l #4,sp

	/*Restore system copper list(s). */
	custom->cop1lc=(ULONG)GfxBase->copinit;
     998:	movea.l 3d18 <GfxBase>,a0
     99e:	move.l 38(a0),d0
     9a2:	movea.l 3d10 <custom>,a0
     9a8:	move.l d0,128(a0)
	custom->cop2lc=(ULONG)GfxBase->LOFlist;
     9ac:	movea.l 3d18 <GfxBase>,a0
     9b2:	move.l 50(a0),d0
     9b6:	movea.l 3d10 <custom>,a0
     9bc:	move.l d0,132(a0)
	custom->copjmp1=0x7fff; //start coppper
     9c0:	movea.l 3d10 <custom>,a0
     9c6:	move.w #32767,136(a0)

	/*Restore all interrupts and DMA settings. */
	custom->intena=SystemInts|0x8000;
     9cc:	move.w 3d1c <SystemInts>,d0
     9d2:	movea.l 3d10 <custom>,a0
     9d8:	ori.w #-32768,d0
     9dc:	move.w d0,154(a0)
	custom->dmacon=SystemDMA|0x8000;
     9e0:	move.w 3d1e <SystemDMA>,d0
     9e6:	movea.l 3d10 <custom>,a0
     9ec:	ori.w #-32768,d0
     9f0:	move.w d0,150(a0)
	custom->adkcon=SystemADKCON|0x8000;
     9f4:	move.w 3d20 <SystemADKCON>,d0
     9fa:	movea.l 3d10 <custom>,a0
     a00:	ori.w #-32768,d0
     a04:	move.w d0,158(a0)

    // democontrol();

	WaitBlit();
     a08:	move.l 3d18 <GfxBase>,d0
     a0e:	movea.l d0,a6
     a10:	jsr -228(a6)
	DisownBlitter();
     a14:	move.l 3d18 <GfxBase>,d0
     a1a:	movea.l d0,a6
     a1c:	jsr -462(a6)
	Enable();
     a20:	move.l 3d0c <SysBase>,d0
     a26:	movea.l d0,a6
     a28:	jsr -126(a6)

	LoadView(ActiView);
     a2c:	move.l 3d2a <ActiView>,4(sp)
     a34:	move.l 3d18 <GfxBase>,d0
     a3a:	movea.l d0,a6
     a3c:	movea.l 4(sp),a1
     a40:	jsr -222(a6)
	WaitTOF();
     a44:	move.l 3d18 <GfxBase>,d0
     a4a:	movea.l d0,a6
     a4c:	jsr -270(a6)
	WaitTOF();
     a50:	move.l 3d18 <GfxBase>,d0
     a56:	movea.l d0,a6
     a58:	jsr -270(a6)

	Permit();
     a5c:	move.l 3d0c <SysBase>,d0
     a62:	movea.l d0,a6
     a64:	jsr -138(a6)
}
     a68:	nop
     a6a:	movea.l (sp)+,a6
     a6c:	addq.l #4,sp
     a6e:	rts

00000a70 <interruptHandler>:
__attribute__((always_inline)) inline short MouseRight(){return !((*(volatile UWORD*)0xdff016)&(1<<10));}

// DEMO - EMBED
volatile short frameCounter = 0;

static __attribute__((interrupt)) void interruptHandler() {
     a70:	move.l a0,-(sp)
     a72:	move.l d0,-(sp)
	custom->intreq=(1<<INTB_VERTB); custom->intreq=(1<<INTB_VERTB); //reset vbl req. twice for a4000 bug.
     a74:	movea.l 3d10 <custom>,a0
     a7a:	move.w #32,156(a0)
     a80:	movea.l 3d10 <custom>,a0
     a86:	move.w #32,156(a0)

	// DEMO - increment frameCounter
	frameCounter++;
     a8c:	move.w 3d2e <frameCounter>,d0
     a92:	addq.w #1,d0
     a94:	move.w d0,3d2e <frameCounter>
}
     a9a:	nop
     a9c:	move.l (sp)+,d0
     a9e:	movea.l (sp)+,a0
     aa0:	rte

00000aa2 <main>:
static void Wait10() { WaitLine(0x10); }
static void Wait11() { WaitLine(0x11); }
static void Wait12() { WaitLine(0x12); }
static void Wait13() { WaitLine(0x13); }

int main() {
     aa2:	    lea -64(sp),sp
     aa6:	    movem.l d2-d3/a6,-(sp)
	SysBase = *((struct ExecBase**)4UL);
     aaa:	    movea.w #4,a0
     aae:	    move.l (a0),d0
     ab0:	    move.l d0,3d0c <SysBase>
	custom = (struct Custom*)0xdff000;
     ab6:	    move.l #14675968,3d10 <custom>

	// We will use the graphics library only to locate and restore the system copper list once we are through.
	GfxBase = (struct GfxBase *)OpenLibrary((CONST_STRPTR)"graphics.library",0);
     ac0:	    move.l #4671,72(sp)
     ac8:	    clr.l 68(sp)
     acc:	    move.l 3d0c <SysBase>,d0
     ad2:	    movea.l d0,a6
     ad4:	    movea.l 72(sp),a1
     ad8:	    move.l 68(sp),d0
     adc:	    jsr -552(a6)
     ae0:	    move.l d0,64(sp)
     ae4:	    move.l 64(sp),d0
     ae8:	    move.l d0,3d18 <GfxBase>
	if (!GfxBase)
     aee:	    move.l 3d18 <GfxBase>,d0
     af4:	,-- bne.s b0a <main+0x68>
		Exit(0);
     af6:	|   clr.l 60(sp)
     afa:	|   move.l 3d14 <DOSBase>,d0
     b00:	|   movea.l d0,a6
     b02:	|   move.l 60(sp),d1
     b06:	|   jsr -144(a6)

	// used for printing
	DOSBase = (struct DosLibrary*)OpenLibrary((CONST_STRPTR)"dos.library", 0);
     b0a:	'-> move.l #4688,56(sp)
     b12:	    clr.l 52(sp)
     b16:	    move.l 3d0c <SysBase>,d0
     b1c:	    movea.l d0,a6
     b1e:	    movea.l 56(sp),a1
     b22:	    move.l 52(sp),d0
     b26:	    jsr -552(a6)
     b2a:	    move.l d0,48(sp)
     b2e:	    move.l 48(sp),d0
     b32:	    move.l d0,3d14 <DOSBase>
	if (!DOSBase)
     b38:	    move.l 3d14 <DOSBase>,d0
     b3e:	,-- bne.s b54 <main+0xb2>
		Exit(0);
     b40:	|   clr.l 44(sp)
     b44:	|   move.l 3d14 <DOSBase>,d0
     b4a:	|   movea.l d0,a6
     b4c:	|   move.l 44(sp),d1
     b50:	|   jsr -144(a6)

	KPrintF("Hello debugger from Amiga!\n");
     b54:	'-> pea 125c <PutChar+0xdc>
     b5a:	    jsr c7a <KPrintF>
     b60:	    addq.l #4,sp

	Write(Output(), (APTR)"Hello console!\n", 15);
     b62:	    move.l 3d14 <DOSBase>,d0
     b68:	    movea.l d0,a6
     b6a:	    jsr -60(a6)
     b6e:	    move.l d0,40(sp)
     b72:	    move.l 40(sp),d0
     b76:	    move.l d0,36(sp)
     b7a:	    move.l #4728,32(sp)
     b82:	    moveq #15,d0
     b84:	    move.l d0,28(sp)
     b88:	    move.l 3d14 <DOSBase>,d0
     b8e:	    movea.l d0,a6
     b90:	    move.l 36(sp),d1
     b94:	    move.l 32(sp),d2
     b98:	    move.l 28(sp),d3
     b9c:	    jsr -48(a6)
     ba0:	    move.l d0,24(sp)
	Delay(50);
     ba4:	    moveq #50,d0
     ba6:	    move.l d0,20(sp)
     baa:	    move.l 3d14 <DOSBase>,d0
     bb0:	    movea.l d0,a6
     bb2:	    move.l 20(sp),d1
     bb6:	    jsr -198(a6)

	warpmode(1);
     bba:	    pea 1 <_start+0x1>
     bbe:	    jsr ce4 <warpmode>
     bc4:	    addq.l #4,sp
	// TODO: precalc stuff here

    warpmode(0);
     bc6:	    clr.l -(sp)
     bc8:	    jsr ce4 <warpmode>
     bce:	    addq.l #4,sp

	TakeSystem();
     bd0:	    jsr 828 <TakeSystem>
	sup_waitVBL();
     bd6:	    jsr 10aa <sup_waitVBL>
	// DEMO
    custom->dmacon = 0x83ff;
     bdc:	    movea.l 3d10 <custom>,a0
     be2:	    move.w #-31745,150(a0)
	custom->intena=0xc020;//Enable vblank
     be8:	    movea.l 3d10 <custom>,a0
     bee:	    move.w #-16352,154(a0)
	SetInterruptHandler((APTR)interruptHandler);
     bf4:	    pea a70 <interruptHandler>
     bfa:	    jsr 80a <SetInterruptHandler>
     c00:	    addq.l #4,sp
	custom->intena = INTF_SETCLR | INTF_INTEN | INTF_VERTB;
     c02:	    movea.l 3d10 <custom>,a0
     c08:	    move.w #-16352,154(a0)

	custom->intreq=(1<<INTB_VERTB);//reset vbl req
     c0e:	    movea.l 3d10 <custom>,a0
     c14:	    move.w #32,156(a0)

    controlDemo();
     c1a:	    jsr c62 <controlDemo>

	// END
	FreeSystem();
     c20:	    jsr 94e <FreeSystem>

	CloseLibrary((struct Library*)DOSBase);
     c26:	    move.l 3d14 <DOSBase>,16(sp)
     c2e:	    move.l 3d0c <SysBase>,d0
     c34:	    movea.l d0,a6
     c36:	    movea.l 16(sp),a1
     c3a:	    jsr -414(a6)
	CloseLibrary((struct Library*)GfxBase);
     c3e:	    move.l 3d18 <GfxBase>,12(sp)
     c46:	    move.l 3d0c <SysBase>,d0
     c4c:	    movea.l d0,a6
     c4e:	    movea.l 12(sp),a1
     c52:	    jsr -414(a6)
     c56:	    moveq #0,d0
}
     c58:	    movem.l (sp)+,d2-d3/a6
     c5c:	    lea 64(sp),sp
     c60:	    rts

00000c62 <controlDemo>:

#include "controlDemo.h"
#include "effect1.h"

void controlDemo() {
    KPrintF("Control Demo started!\n");
     c62:	pea 1288 <PutChar+0x108>
     c68:	jsr c7a <KPrintF>
     c6e:	addq.l #4,sp
    eff1_run();
     c70:	jsr e0 <eff1_run>
     c76:	nop
     c78:	rts

00000c7a <KPrintF>:
void KPrintF(const char* fmt, ...) {
     c7a:	       lea -128(sp),sp
     c7e:	       movem.l a2-a3/a6,-(sp)
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
     c82:	       move.w f0ff60 <amiga.c.1a16882c+0xf06c10>,d0
     c88:	       cmpi.w #20153,d0
     c8c:	   ,-- beq.s cb0 <KPrintF+0x36>
     c8e:	   |   cmpi.w #-24562,d0
     c92:	   +-- beq.s cb0 <KPrintF+0x36>
		RawDoFmt((CONST_STRPTR)fmt, vl, KPutCharX, 0);
     c94:	   |   movea.l 3d0c <SysBase>,a6
     c9a:	   |   movea.l 144(sp),a0
     c9e:	   |   lea 148(sp),a1
     ca2:	   |   lea 1172 <KPutCharX>,a2
     ca8:	   |   suba.l a3,a3
     caa:	   |   jsr -522(a6)
}
     cae:	,--|-- bra.s cda <KPrintF+0x60>
		RawDoFmt((CONST_STRPTR)fmt, vl, PutChar, temp);
     cb0:	|  '-> movea.l 3d0c <SysBase>,a6
     cb6:	|      movea.l 144(sp),a0
     cba:	|      lea 148(sp),a1
     cbe:	|      lea 1180 <PutChar>,a2
     cc4:	|      lea 12(sp),a3
     cc8:	|      jsr -522(a6)
		UaeDbgLog(86, temp);
     ccc:	|      move.l a3,-(sp)
     cce:	|      pea 56 <_start+0x56>
     cd2:	|      jsr f0ff60 <amiga.c.1a16882c+0xf06c10>
	if(*((UWORD *)UaeDbgLog) == 0x4eb9 || *((UWORD *)UaeDbgLog) == 0xa00e) {
     cd8:	|      addq.l #8,sp
}
     cda:	'----> movem.l (sp)+,a2-a3/a6
     cde:	       lea 128(sp),sp
     ce2:	       rts

00000ce4 <warpmode>:

void warpmode(int on) { // bool
     ce4:	          subq.l #8,sp
	long(*UaeConf)(long mode, int index, const char* param, int param_len, char* outbuf, int outbuf_len);
	UaeConf = (long(*)(long, int, const char*, int, char*, int))0xf0ff60;
     ce6:	          move.l #15794016,4(sp)
	if(*((UWORD *)UaeConf) == 0x4eb9 || *((UWORD *)UaeConf) == 0xa00e) {
     cee:	          movea.l 4(sp),a0
     cf2:	          move.w (a0),d0
     cf4:	          cmpi.w #20153,d0
     cf8:	      ,-- beq.s d08 <warpmode+0x24>
     cfa:	      |   movea.l 4(sp),a0
     cfe:	      |   move.w (a0),d0
     d00:	      |   cmpi.w #-24562,d0
     d04:	,-----|-- bne.w e0c <warpmode+0x128>
		char outbuf;
		UaeConf(82, -1, on ? "cpu_speed max" : "cpu_speed real", 0, &outbuf, 1);
     d08:	|     '-> tst.l 12(sp)
     d0c:	|  ,----- beq.s d16 <warpmode+0x32>
     d0e:	|  |      move.l #4767,d0
     d14:	|  |  ,-- bra.s d1c <warpmode+0x38>
     d16:	|  '--|-> move.l #4781,d0
     d1c:	|     '-> pea 1 <_start+0x1>
     d20:	|         move.l sp,d1
     d22:	|         addq.l #7,d1
     d24:	|         move.l d1,-(sp)
     d26:	|         clr.l -(sp)
     d28:	|         move.l d0,-(sp)
     d2a:	|         pea ffffffff <amiga.c.1a16882c+0xffff6caf>
     d2e:	|         pea 52 <_start+0x52>
     d32:	|         movea.l 28(sp),a0
     d36:	|         jsr (a0)
     d38:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "cpu_cycle_exact false" : "cpu_cycle_exact true", 0, &outbuf, 1);
     d3c:	|         tst.l 12(sp)
     d40:	|  ,----- beq.s d4a <warpmode+0x66>
     d42:	|  |      move.l #4796,d0
     d48:	|  |  ,-- bra.s d50 <warpmode+0x6c>
     d4a:	|  '--|-> move.l #4818,d0
     d50:	|     '-> pea 1 <_start+0x1>
     d54:	|         move.l sp,d1
     d56:	|         addq.l #7,d1
     d58:	|         move.l d1,-(sp)
     d5a:	|         clr.l -(sp)
     d5c:	|         move.l d0,-(sp)
     d5e:	|         pea ffffffff <amiga.c.1a16882c+0xffff6caf>
     d62:	|         pea 52 <_start+0x52>
     d66:	|         movea.l 28(sp),a0
     d6a:	|         jsr (a0)
     d6c:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "cpu_memory_cycle_exact false" : "cpu_memory_cycle_exact true", 0, &outbuf, 1);
     d70:	|         tst.l 12(sp)
     d74:	|  ,----- beq.s d7e <warpmode+0x9a>
     d76:	|  |      move.l #4839,d0
     d7c:	|  |  ,-- bra.s d84 <warpmode+0xa0>
     d7e:	|  '--|-> move.l #4868,d0
     d84:	|     '-> pea 1 <_start+0x1>
     d88:	|         move.l sp,d1
     d8a:	|         addq.l #7,d1
     d8c:	|         move.l d1,-(sp)
     d8e:	|         clr.l -(sp)
     d90:	|         move.l d0,-(sp)
     d92:	|         pea ffffffff <amiga.c.1a16882c+0xffff6caf>
     d96:	|         pea 52 <_start+0x52>
     d9a:	|         movea.l 28(sp),a0
     d9e:	|         jsr (a0)
     da0:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "blitter_cycle_exact false" : "blitter_cycle_exact true", 0, &outbuf, 1);
     da4:	|         tst.l 12(sp)
     da8:	|  ,----- beq.s db2 <warpmode+0xce>
     daa:	|  |      move.l #4896,d0
     db0:	|  |  ,-- bra.s db8 <warpmode+0xd4>
     db2:	|  '--|-> move.l #4922,d0
     db8:	|     '-> pea 1 <_start+0x1>
     dbc:	|         move.l sp,d1
     dbe:	|         addq.l #7,d1
     dc0:	|         move.l d1,-(sp)
     dc2:	|         clr.l -(sp)
     dc4:	|         move.l d0,-(sp)
     dc6:	|         pea ffffffff <amiga.c.1a16882c+0xffff6caf>
     dca:	|         pea 52 <_start+0x52>
     dce:	|         movea.l 28(sp),a0
     dd2:	|         jsr (a0)
     dd4:	|         lea 24(sp),sp
		UaeConf(82, -1, on ? "warp true" : "warp false", 0, &outbuf, 1);
     dd8:	|         tst.l 12(sp)
     ddc:	|  ,----- beq.s de6 <warpmode+0x102>
     dde:	|  |      move.l #4947,d0
     de4:	|  |  ,-- bra.s dec <warpmode+0x108>
     de6:	|  '--|-> move.l #4957,d0
     dec:	|     '-> pea 1 <_start+0x1>
     df0:	|         move.l sp,d1
     df2:	|         addq.l #7,d1
     df4:	|         move.l d1,-(sp)
     df6:	|         clr.l -(sp)
     df8:	|         move.l d0,-(sp)
     dfa:	|         pea ffffffff <amiga.c.1a16882c+0xffff6caf>
     dfe:	|         pea 52 <_start+0x52>
     e02:	|         movea.l 28(sp),a0
     e06:	|         jsr (a0)
     e08:	|         lea 24(sp),sp
	}
}
     e0c:	'-------> nop
     e0e:	          addq.l #8,sp
     e10:	          rts

00000e12 <debug_cmd>:

static void debug_cmd(unsigned int arg1, unsigned int arg2, unsigned int arg3, unsigned int arg4) {
     e12:	       subq.l #4,sp
	long(*UaeLib)(unsigned int arg0, unsigned int arg1, unsigned int arg2, unsigned int arg3, unsigned int arg4);
	UaeLib = (long(*)(unsigned int, unsigned int, unsigned int, unsigned int, unsigned int))0xf0ff60;
     e14:	       move.l #15794016,(sp)
	if(*((UWORD *)UaeLib) == 0x4eb9 || *((UWORD *)UaeLib) == 0xa00e) {
     e1a:	       movea.l (sp),a0
     e1c:	       move.w (a0),d0
     e1e:	       cmpi.w #20153,d0
     e22:	   ,-- beq.s e2e <debug_cmd+0x1c>
     e24:	   |   movea.l (sp),a0
     e26:	   |   move.w (a0),d0
     e28:	   |   cmpi.w #-24562,d0
     e2c:	,--|-- bne.s e4c <debug_cmd+0x3a>
		UaeLib(88, arg1, arg2, arg3, arg4);
     e2e:	|  '-> move.l 20(sp),-(sp)
     e32:	|      move.l 20(sp),-(sp)
     e36:	|      move.l 20(sp),-(sp)
     e3a:	|      move.l 20(sp),-(sp)
     e3e:	|      pea 58 <_start+0x58>
     e42:	|      movea.l 20(sp),a0
     e46:	|      jsr (a0)
     e48:	|      lea 20(sp),sp
	}
}
     e4c:	'----> nop
     e4e:	       addq.l #4,sp
     e50:	       rts

00000e52 <debug_start_idle>:
	debug_cmd(barto_cmd_text, (((unsigned int)left) << 16) | ((unsigned int)top), (unsigned int)text, color);
}

// profiler
void debug_start_idle() {
	debug_cmd(barto_cmd_set_idle, 1, 0, 0);
     e52:	clr.l -(sp)
     e54:	clr.l -(sp)
     e56:	pea 1 <_start+0x1>
     e5a:	pea 5 <_start+0x5>
     e5e:	jsr e12 <debug_cmd>
     e64:	lea 16(sp),sp
}
     e68:	nop
     e6a:	rts

00000e6c <debug_stop_idle>:

void debug_stop_idle() {
	debug_cmd(barto_cmd_set_idle, 0, 0, 0);
     e6c:	clr.l -(sp)
     e6e:	clr.l -(sp)
     e70:	clr.l -(sp)
     e72:	pea 5 <_start+0x5>
     e76:	jsr e12 <debug_cmd>
     e7c:	lea 16(sp),sp
}
     e80:	nop
     e82:	rts

00000e84 <my_strncpy>:

// gfx debugger
static void my_strncpy(char* destination, const char* source, unsigned long num) {
     e84:	       move.l d2,-(sp)
	while(*source && --num > 0)
     e86:	   ,-- bra.s ea8 <my_strncpy+0x24>
		*destination++ = *source++;
     e88:	,--|-> move.l 12(sp),d1
     e8c:	|  |   move.l d1,d0
     e8e:	|  |   addq.l #1,d0
     e90:	|  |   move.l d0,12(sp)
     e94:	|  |   move.l 8(sp),d0
     e98:	|  |   move.l d0,d2
     e9a:	|  |   addq.l #1,d2
     e9c:	|  |   move.l d2,8(sp)
     ea0:	|  |   movea.l d1,a0
     ea2:	|  |   move.b (a0),d1
     ea4:	|  |   movea.l d0,a0
     ea6:	|  |   move.b d1,(a0)
	while(*source && --num > 0)
     ea8:	|  '-> movea.l 12(sp),a0
     eac:	|      move.b (a0),d0
     eae:	|  ,-- beq.s eb6 <my_strncpy+0x32>
     eb0:	|  |   subq.l #1,16(sp)
     eb4:	'--|-- bne.s e88 <my_strncpy+0x4>
	*destination = '\0';
     eb6:	   '-> movea.l 8(sp),a0
     eba:	       clr.b (a0)
}
     ebc:	       nop
     ebe:	       move.l (sp)+,d2
     ec0:	       rts

00000ec2 <debug_register_bitmap>:

void debug_register_bitmap(const void* addr, const char* name, short width, short height, short numPlanes, unsigned short flags) {
     ec2:	    lea -60(sp),sp
     ec6:	    movea.l 72(sp),a1
     eca:	    movea.l 76(sp),a0
     ece:	    move.l 80(sp),d1
     ed2:	    move.l 84(sp),d0
     ed6:	    movea.w a1,a1
     ed8:	    move.w a1,8(sp)
     edc:	    movea.w a0,a0
     ede:	    move.w a0,6(sp)
     ee2:	    move.w d1,d1
     ee4:	    move.w d1,4(sp)
     ee8:	    move.w d0,d0
     eea:	    move.w d0,2(sp)
	struct debug_resource resource = {
     eee:	    lea 10(sp),a0
     ef2:	    clr.l (a0)
     ef4:	    addq.l #4,a0
     ef6:	    clr.l (a0)
     ef8:	    addq.l #4,a0
     efa:	    clr.l (a0)
     efc:	    addq.l #4,a0
     efe:	    clr.l (a0)
     f00:	    addq.l #4,a0
     f02:	    clr.l (a0)
     f04:	    addq.l #4,a0
     f06:	    clr.l (a0)
     f08:	    addq.l #4,a0
     f0a:	    clr.l (a0)
     f0c:	    addq.l #4,a0
     f0e:	    clr.l (a0)
     f10:	    addq.l #4,a0
     f12:	    clr.l (a0)
     f14:	    addq.l #4,a0
     f16:	    clr.l (a0)
     f18:	    addq.l #4,a0
     f1a:	    clr.l (a0)
     f1c:	    addq.l #4,a0
     f1e:	    clr.l (a0)
     f20:	    addq.l #4,a0
     f22:	    clr.w (a0)
     f24:	    addq.l #2,a0
		.address = (unsigned int)addr,
     f26:	    move.l 64(sp),d0
	struct debug_resource resource = {
     f2a:	    move.l d0,10(sp)
		.size = width / 8 * height * numPlanes,
     f2e:	    move.w 8(sp),d0
     f32:	,-- bpl.s f36 <debug_register_bitmap+0x74>
     f34:	|   addq.w #7,d0
     f36:	'-> asr.w #3,d0
     f38:	    movea.w d0,a0
     f3a:	    movea.w 6(sp),a1
     f3e:	    move.l a1,-(sp)
     f40:	    move.l a0,-(sp)
     f42:	    jsr 1150 <__mulsi3>
     f48:	    addq.l #8,sp
     f4a:	    movea.w 4(sp),a0
     f4e:	    move.l a0,-(sp)
     f50:	    move.l d0,-(sp)
     f52:	    jsr 1150 <__mulsi3>
     f58:	    addq.l #8,sp
	struct debug_resource resource = {
     f5a:	    move.l d0,14(sp)
     f5e:	    move.w 2(sp),52(sp)
     f64:	    move.w 8(sp),54(sp)
     f6a:	    move.w 6(sp),56(sp)
     f70:	    move.w 4(sp),58(sp)
		.type = debug_resource_type_bitmap,
		.flags = flags,
		.bitmap = { width, height, numPlanes }
	};

	if (flags & debug_resource_bitmap_masked)
     f76:	    moveq #0,d0
     f78:	    move.w 2(sp),d0
     f7c:	    moveq #2,d1
     f7e:	    and.l d1,d0
     f80:	,-- beq.s f8c <debug_register_bitmap+0xca>
		resource.size *= 2;
     f82:	|   move.l 14(sp),d0
     f86:	|   add.l d0,d0
     f88:	|   move.l d0,14(sp)

	my_strncpy(resource.name, name, sizeof(resource.name));
     f8c:	'-> pea 20 <_start+0x20>
     f90:	    move.l 72(sp),-(sp)
     f94:	    lea 18(sp),a0
     f98:	    move.l a0,d0
     f9a:	    addq.l #8,d0
     f9c:	    move.l d0,-(sp)
     f9e:	    jsr e84 <my_strncpy>
     fa4:	    lea 12(sp),sp
	debug_cmd(barto_cmd_register_resource, (unsigned int)&resource, 0, 0);
     fa8:	    lea 10(sp),a0
     fac:	    clr.l -(sp)
     fae:	    clr.l -(sp)
     fb0:	    move.l a0,-(sp)
     fb2:	    pea 4 <_start+0x4>
     fb6:	    jsr e12 <debug_cmd>
     fbc:	    lea 16(sp),sp
}
     fc0:	    nop
     fc2:	    lea 60(sp),sp
     fc6:	    rts

00000fc8 <sup_allocVec>:
#include <hardware/intbits.h>

#include "gcc8_c.h"
#include "amiga.h"

APTR sup_allocVec( ULONG bytesize, ULONG requirements ) {
     fc8:	    lea -24(sp),sp
     fcc:	    move.l a6,-(sp)
    ULONG *retval = AllocMem( bytesize+12, requirements );
     fce:	    moveq #12,d0
     fd0:	    add.l 32(sp),d0
     fd4:	    move.l d0,24(sp)
     fd8:	    move.l 36(sp),20(sp)
     fde:	    move.l 3d0c <SysBase>,d0
     fe4:	    movea.l d0,a6
     fe6:	    move.l 24(sp),d0
     fea:	    move.l 20(sp),d1
     fee:	    jsr -198(a6)
     ff2:	    move.l d0,16(sp)
     ff6:	    move.l 16(sp),d0
     ffa:	    move.l d0,12(sp)


    if( retval == 0) {
     ffe:	,-- bne.s 1028 <sup_allocVec+0x60>
        KPrintF("sup_AllocVec: Allocation of ram failed. Reboot recommended\n", 40);
    1000:	|   pea 28 <_start+0x28>
    1004:	|   pea 1368 <PutChar+0x1e8>
    100a:	|   jsr c7a <KPrintF>
    1010:	|   addq.l #8,sp
        Exit(1);
    1012:	|   moveq #1,d0
    1014:	|   move.l d0,8(sp)
    1018:	|   move.l 3d14 <DOSBase>,d0
    101e:	|   movea.l d0,a6
    1020:	|   move.l 8(sp),d1
    1024:	|   jsr -144(a6)
    }

    retval[0] = 0xDEADBEEF;
    1028:	'-> movea.l 12(sp),a0
    102c:	    move.l #-559038737,(a0)
    retval[1] = bytesize;
    1032:	    movea.l 12(sp),a0
    1036:	    addq.l #4,a0
    1038:	    move.l 32(sp),(a0)
    retval += 2;
    103c:	    addq.l #8,12(sp)

    ULONG *endmarker = (ULONG *) ( (UBYTE *) retval + bytesize);
    1040:	    move.l 12(sp),d0
    1044:	    add.l 32(sp),d0
    1048:	    move.l d0,4(sp)
    *endmarker = 0xBEEFDEAD;
    104c:	    movea.l 4(sp),a0
    1050:	    move.l #-1091576147,(a0)

    return retval;
    1056:	    move.l 12(sp),d0
}
    105a:	    movea.l (sp)+,a6
    105c:	    lea 24(sp),sp
    1060:	    rts

00001062 <sup_checkMemory>:

BOOL sup_checkMemory( APTR memptr)  {
    1062:	       subq.l #8,sp
    memptr -= 8;
    1064:	       subq.l #8,12(sp)
    ULONG *memory = memptr;
    1068:	       move.l 12(sp),4(sp)

    if(*memory != 0xDEADBEEF) {
    106e:	       movea.l 4(sp),a0
    1072:	       move.l (a0),d0
    1074:	       cmpi.l #-559038737,d0
    107a:	   ,-- beq.s 1080 <sup_checkMemory+0x1e>
        return FALSE;
    107c:	   |   clr.w d0
    107e:	,--|-- bra.s 10a6 <sup_checkMemory+0x44>
    }
    ULONG length = memory[1];
    1080:	|  '-> movea.l 4(sp),a0
    1084:	|      move.l 4(a0),(sp)
    memory += length/4 + 2;
    1088:	|      moveq #-4,d0
    108a:	|      and.l (sp),d0
    108c:	|      addq.l #8,d0
    108e:	|      add.l d0,4(sp)
    if(*memory != 0xBEEFDEAD) {
    1092:	|      movea.l 4(sp),a0
    1096:	|      move.l (a0),d0
    1098:	|      cmpi.l #-1091576147,d0
    109e:	|  ,-- beq.s 10a4 <sup_checkMemory+0x42>
        return FALSE;
    10a0:	|  |   clr.w d0
    10a2:	+--|-- bra.s 10a6 <sup_checkMemory+0x44>
    }

    return TRUE;
    10a4:	|  '-> moveq #1,d0
}
    10a6:	'----> addq.l #8,sp
    10a8:	       rts

000010aa <sup_waitVBL>:

//vblank begins at vpos 312 hpos 1 and ends at vpos 25 hpos 1
//vsync begins at line 2 hpos 132 and ends at vpos 5 hpos 18
void sup_waitVBL() {
    10aa:	       subq.l #8,sp
	debug_start_idle();
    10ac:	       jsr e52 <debug_start_idle>
	while (1) {
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    10b2:	   ,-> movea.l #14675972,a0
    10b8:	   |   move.l (a0),d0
    10ba:	   |   move.l d0,(sp)
		vpos&=0x1ff00;
    10bc:	   |   move.l (sp),d0
    10be:	   |   andi.l #130816,d0
    10c4:	   |   move.l d0,(sp)
		if (vpos!=(311<<8))
    10c6:	   |   move.l (sp),d0
    10c8:	   |   cmpi.l #79616,d0
    10ce:	   '-- beq.s 10b2 <sup_waitVBL+0x8>
			break;
	}
	while (1) {
		volatile ULONG vpos=*(volatile ULONG*)0xDFF004;
    10d0:	,----> movea.l #14675972,a0
    10d6:	|      move.l (a0),d0
    10d8:	|      move.l d0,4(sp)
		vpos&=0x1ff00;
    10dc:	|      move.l 4(sp),d0
    10e0:	|      andi.l #130816,d0
    10e6:	|      move.l d0,4(sp)
		if (vpos==(311<<8))
    10ea:	|      move.l 4(sp),d0
    10ee:	|      cmpi.l #79616,d0
    10f4:	|  ,-- beq.s 10f8 <sup_waitVBL+0x4e>
	while (1) {
    10f6:	'--|-- bra.s 10d0 <sup_waitVBL+0x26>
			break;
    10f8:	   '-> nop
	}
	debug_stop_idle();
    10fa:	       jsr e6c <debug_stop_idle>
}
    1100:	       nop
    1102:	       addq.l #8,sp
    1104:	       rts

00001106 <sup_fillLong>:

void sup_fillLong( ULONG *target, ULONG pattern, ULONG lines,
                                            ULONG linelength, ULONG mod ) {
    1106:	             subq.l #8,sp
  for( ULONG i=0;i<lines; i++) {
    1108:	             clr.l 4(sp)
    110c:	   ,-------- bra.s 113e <sup_fillLong+0x38>
    for( ULONG i2=0;i2<linelength;i2++)
    110e:	,--|-------> clr.l (sp)
    1110:	|  |     ,-- bra.s 1126 <sup_fillLong+0x20>
      *target++ = pattern;
    1112:	|  |  ,--|-> move.l 12(sp),d0
    1116:	|  |  |  |   move.l d0,d1
    1118:	|  |  |  |   addq.l #4,d1
    111a:	|  |  |  |   move.l d1,12(sp)
    111e:	|  |  |  |   movea.l d0,a0
    1120:	|  |  |  |   move.l 16(sp),(a0)
    for( ULONG i2=0;i2<linelength;i2++)
    1124:	|  |  |  |   addq.l #1,(sp)
    1126:	|  |  |  '-> move.l (sp),d0
    1128:	|  |  |      cmp.l 24(sp),d0
    112c:	|  |  '----- bcs.s 1112 <sup_fillLong+0xc>
    target += mod;
    112e:	|  |         move.l 28(sp),d0
    1132:	|  |         add.l d0,d0
    1134:	|  |         add.l d0,d0
    1136:	|  |         add.l d0,12(sp)
  for( ULONG i=0;i<lines; i++) {
    113a:	|  |         addq.l #1,4(sp)
    113e:	|  '-------> move.l 4(sp),d1
    1142:	|            cmp.l 20(sp),d1
    1146:	'----------- bcs.s 110e <sup_fillLong+0x8>
  }
}
    1148:	             nop
    114a:	             nop
    114c:	             addq.l #8,sp
    114e:	             rts

00001150 <__mulsi3>:
	.section .text.__mulsi3,"ax",@progbits
	.type __mulsi3, function
	.globl	__mulsi3
__mulsi3:
	.cfi_startproc
	movew	sp@(4), d0	/* x0 -> d0 */
    1150:	move.w 4(sp),d0
	muluw	sp@(10), d0	/* x0*y1 */
    1154:	mulu.w 10(sp),d0
	movew	sp@(6), d1	/* x1 -> d1 */
    1158:	move.w 6(sp),d1
	muluw	sp@(8), d1	/* x1*y0 */
    115c:	mulu.w 8(sp),d1
	addw	d1, d0
    1160:	add.w d1,d0
	swap	d0
    1162:	swap d0
	clrw	d0
    1164:	clr.w d0
	movew	sp@(6), d1	/* x1 -> d1 */
    1166:	move.w 6(sp),d1
	muluw	sp@(10), d1	/* x1*y1 */
    116a:	mulu.w 10(sp),d1
	addl	d1, d0
    116e:	add.l d1,d0
	rts
    1170:	rts

00001172 <KPutCharX>:
	.type KPutCharX, function
	.globl	KPutCharX

KPutCharX:
	.cfi_startproc
    move.l  a6, -(sp)
    1172:	move.l a6,-(sp)
	.cfi_adjust_cfa_offset 4
    move.l  4.w, a6
    1174:	movea.l 4 <_start+0x4>,a6
    jsr     -0x204(a6)
    1178:	jsr -516(a6)
    move.l (sp)+, a6
    117c:	movea.l (sp)+,a6
	.cfi_adjust_cfa_offset -4
    rts
    117e:	rts

00001180 <PutChar>:
	.type PutChar, function
	.globl	PutChar

PutChar:
	.cfi_startproc
	move.b d0, (a3)+
    1180:	move.b d0,(a3)+
	rts
    1182:	rts
