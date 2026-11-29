; ==========================================================================
; SD SNATCHER - Konami (1990) - MSX2 + cartucho de sonido - tres discos de 720 KB - sonido (se ejecuta en 0x4400)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04400


; ======================================================================
; CODIGO 0x4400..0x4922  (1314 bytes)
; ======================================================================


L_4400:
	jp L_4409		;4400
L_4403:
	jp L_4424		;4403
L_4406:
	jp L_4643		;4406
L_4409:
	ld hl,0ffffh		;4409
	ld (0424bh),hl		;440c
	ld hl,0424dh		;440f
	ld de,0424eh		;4412
	ld (hl),001h		;4415
	ld bc,0000eh		;4417
	ldir		;441a
	call L_55AC		;441c
	ld a,0bfh		;441f
	jp L_5424		;4421
L_4424:
	ld c,a			;4424
	ld (04261h),a		;4425
	cp 0f0h		;4428
	jp z,L_445A		;442a
	cp 0f3h		;442d
	jp z,L_4527		;442f
	cp 0f4h		;4432
	jp z,L_4532		;4434
	cp 0f5h		;4437
	jp z,L_453A		;4439
	cp 0f6h		;443c
	jp z,L_4542		;443e
	cp 0f7h		;4441
	jp z,L_454A		;4443
	cp 0f9h		;4446
	jp z,L_4636		;4448
	cp 0f8h		;444b
	jp z,L_4606		;444d
	cp 0f1h		;4450
	jp z,L_4558		;4452
	cp 0f2h		;4455
	call z,L_459A		;4457
L_445A:
	ld hl,0dd22h		;445a
	bit 0,(hl)		;445d
	jp nz,L_4465		;445f
	dec hl			;4462
	res 0,(hl)		;4463
L_4465:
	ld hl,06631h		;4465
	add a,c			;4468
	ld e,a			;4469
	ld d,000h		;446a
	jp nc,L_4471		;446c
	ld d,001h		;446f
L_4471:
	add hl,de			;4471
	ld e,(hl)			;4472
	inc hl			;4473
	ld d,(hl)			;4474
	ex de,hl			;4475
	ld a,(hl)			;4476
	ld b,a			;4477
	inc hl			;4478
	ld c,(hl)			;4479
	ex de,hl			;447a
	inc de			;447b
	cp 010h		;447c
	jp z,L_451E		;447e
	cp 030h		;4481
	jp nz,L_4495		;4483
	ld a,c			;4486
	ld hl,04081h		;4487
	cp (hl)			;448a
	ret c			;448b
	call L_44FB		;448c
	ld hl,040c1h		;448f
	jp L_44FB		;4492
L_4495:
	ld a,c			;4495
	ld hl,04001h		;4496
	cp (hl)			;4499
	ret c			;449a
	ld a,(04261h)		;449b
	ld (0dd18h),a		;449e   ; 0xDD18 nombre_jugador+7 = A (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
	call L_4527		;44a1
	ld a,b			;44a4
	cp 0cfh		;44a5
	jp nz,L_44CE		;44a7
	ld hl,04001h		;44aa
	call L_44FB		;44ad
	ld hl,04041h		;44b0
	call L_44FB		;44b3
	ld hl,04101h		;44b6
	call L_44FB		;44b9
	ld hl,04141h		;44bc
	call L_44FB		;44bf
	ld hl,04181h		;44c2
	call L_44FB		;44c5
	ld hl,041c1h		;44c8
	jp L_44FB		;44cb
L_44CE:
	ld hl,04001h		;44ce
	call L_44FB		;44d1
	ld hl,04041h		;44d4
	call L_44FB		;44d7
	ld hl,04081h		;44da
	call L_44FB		;44dd
	ld hl,040c1h		;44e0
	call L_44FB		;44e3
	ld hl,04101h		;44e6
	call L_44FB		;44e9
	ld hl,04141h		;44ec
	call L_44FB		;44ef
	ld hl,04181h		;44f2
	call L_44FB		;44f5
	ld hl,041c1h		;44f8
L_44FB:
	ld (hl),c			;44fb
	dec hl			;44fc
	ld a,(04261h)		;44fd
	ld (hl),a			;4500
	inc hl			;4501
	inc hl			;4502
	ld a,(de)			;4503
	ld (hl),a			;4504
	inc hl			;4505
	inc de			;4506
	ld a,(de)			;4507
	ld (hl),a			;4508
	inc hl			;4509
	ld a,001h		;450a
	ld (hl),a			;450c
	inc de			;450d
	inc hl			;450e
	push bc			;450f
	push de			;4510
	ld d,h			;4511
	ld e,l			;4512
	inc de			;4513
	ld bc,0003ah		;4514
	ld (hl),000h		;4517
	ldir		;4519
	pop de			;451b
	pop bc			;451c
	ret			;451d
L_451E:
	ld a,c			;451e
	ld hl,040c1h		;451f
	cp (hl)			;4522
	ret c			;4523
	jp L_44FB		;4524
L_4527:
	ld a,(04240h)		;4527
	and 00eh		;452a
	ld (04240h),a		;452c
	jp L_4551		;452f
L_4532:
	ld hl,04240h		;4532
	set 4,(hl)		;4535
	jp L_454F		;4537
L_453A:
	ld hl,04240h		;453a
	set 5,(hl)		;453d
	jp L_454F		;453f
L_4542:
	ld hl,04240h		;4542
	set 6,(hl)		;4545
	jp L_454F		;4547
L_454A:
	ld hl,04240h		;454a
	set 7,(hl)		;454d
L_454F:
	set 0,(hl)		;454f
L_4551:
	ld hl,00000h		;4551
	ld (04241h),hl		;4554
	ret			;4557
L_4558:
	ld hl,0dd22h		;4558
	res 0,(hl)		;455b
	dec hl			;455d
	bit 0,(hl)		;455e
	ret nz			;4560
	ld hl,04240h		;4561
	res 1,(hl)		;4564
	bit 2,(hl)		;4566
	jp z,L_456F		;4568
	res 2,(hl)		;456b
	set 0,(hl)		;456d
L_456F:
	ld hl,04200h		;456f
	ld de,040c0h		;4572
	ld bc,00040h		;4575
	ldir		;4578
	ld hl,040ebh		;457a
	set 7,(hl)		;457d
	ld a,(0425dh)		;457f
	ld (0400fh),a		;4582
	ld a,(0425eh)		;4585
	ld (0404fh),a		;4588
	ld a,(0425fh)		;458b
	ld (0408fh),a		;458e
	ld hl,0ffffh		;4591
	ld (0424bh),hl		;4594
	jp L_55AC		;4597
L_459A:
	ld hl,0dd22h		;459a
	set 0,(hl)		;459d
	dec hl			;459f
	bit 0,(hl)		;45a0
	ret nz			;45a2
	ld hl,04240h		;45a3
	set 1,(hl)		;45a6
	bit 0,(hl)		;45a8
	jp z,L_45B1		;45aa
	res 0,(hl)		;45ad
	set 2,(hl)		;45af
L_45B1:
	ld hl,040c0h		;45b1
	ld de,04200h		;45b4
	ld bc,00040h		;45b7
	ldir		;45ba
	ld a,(0400fh)		;45bc
	ld (0425dh),a		;45bf
	ld a,(0404fh)		;45c2
	ld (0425eh),a		;45c5
	ld a,(0408fh)		;45c8
	ld (0425fh),a		;45cb
	xor a			;45ce
	ld (0400fh),a		;45cf
	ld (0404fh),a		;45d2
	ld (0408fh),a		;45d5
	ld a,(0400eh)		;45d8
	res 4,a		;45db
	ld (0400eh),a		;45dd
	ld a,(0404eh)		;45e0
	res 4,a		;45e3
	ld (0404eh),a		;45e5
	ld a,(0408eh)		;45e8
	res 4,a		;45eb
	ld (0408eh),a		;45ed
	call L_571F		;45f0
	ld hl,00000h		;45f3
	ld (0b8abh),hl		;45f6
	ld (0b8adh),hl		;45f9
	call L_572C		;45fc
	ld a,003h		;45ff
	ld (04261h),a		;4601
	ld c,a			;4604
	ret			;4605
L_4606:
	call L_4527		;4606
	ld a,001h		;4609
	ld (0dd21h),a		;460b
	ld a,0bfh		;460e
	call L_5424		;4610
	ld a,008h		;4613
	ld e,000h		;4615
	call L_5715		;4617
	inc a			;461a
	call L_5715		;461b
	inc a			;461e
	call L_5715		;461f
	call L_571F		;4622
	xor a			;4625
	ld (0b8aah),a		;4626
	ld hl,00000h		;4629
	ld (0b8abh),hl		;462c
	ld (0b8adh),hl		;462f
	call L_572C		;4632
	ret			;4635
L_4636:
	xor a			;4636
	ld (0dd21h),a		;4637
	ld hl,0ffffh		;463a
	ld (0424bh),hl		;463d
	jp L_55AC		;4640
L_4643:
	ld a,(04243h)		;4643
	call L_5424		;4646
	ld a,(0dd21h)		;4649
	or a			;464c
	ret nz			;464d
	ld hl,04240h		;464e
	bit 1,(hl)		;4651
	jp nz,L_46BE		;4653
	bit 0,(hl)		;4656
	call nz,L_4EC7		;4658
	ld a,001h		;465b
	ld (04244h),a		;465d
	ld ix,04000h		;4660
	call L_46CD		;4664
	ld a,002h		;4667
	ld (04244h),a		;4669
	ld ix,04040h		;466c
	call L_46CD		;4670
	ld a,004h		;4673
	ld (04244h),a		;4675
	ld ix,04080h		;4678
	call L_46CD		;467c
	ld a,008h		;467f
	ld (04244h),a		;4681
	ld ix,040c0h		;4684
	call L_46CD		;4688
	ld a,010h		;468b
	ld (04244h),a		;468d
	ld ix,04100h		;4690
	call L_46CD		;4694
	ld a,020h		;4697
	ld (04244h),a		;4699
	ld ix,04140h		;469c
	call L_46CD		;46a0
	ld a,040h		;46a3
	ld (04244h),a		;46a5
	ld ix,04180h		;46a8
	call L_46CD		;46ac
	ld a,080h		;46af
	ld (04244h),a		;46b1
	ld ix,041c0h		;46b4
	call L_46CD		;46b8
	jp L_534C		;46bb
L_46BE:
	ld a,008h		;46be
	ld (04244h),a		;46c0
	ld ix,040c0h		;46c3
	call L_46CD		;46c7
	jp L_534C		;46ca
L_46CD:
	ld a,(ix+000h)		;46cd
	or a			;46d0
	ret z			;46d1
	dec (ix+004h)		;46d2
	ld a,(ix+004h)		;46d5
	cp 0ffh		;46d8
	jp z,L_46E4		;46da
	or a			;46dd
	jp z,L_46EA		;46de
	jp L_4A20		;46e1
L_46E4:
	dec (ix+01fh)		;46e4
	jp L_4A20		;46e7
L_46EA:
	or (ix+01fh)		;46ea
	jp nz,L_4A20		;46ed
	ld l,(ix+002h)		;46f0
	ld h,(ix+003h)		;46f3
L_46F6:
	ld a,(hl)			;46f6
	cp 0ffh		;46f7
	jp z,L_4F77		;46f9
	cp 0d0h		;46fc
	jp c,L_470A		;46fe
	ex de,hl			;4701
	call L_4FC5		;4702
	ex de,hl			;4705
	inc hl			;4706
	jp L_46F6		;4707
L_470A:
	ld a,(ix+00bh)		;470a
	bit 1,a		;470d
	jp nz,L_492F		;470f
	and 01ch		;4712
	jp nz,L_49AE		;4714
L_4717:
	ld a,(hl)			;4717
	and 00fh		;4718
	ld b,a			;471a
	ld a,(ix+015h)		;471b
	jp z,L_472B		;471e
	ld e,a			;4721
L_4722:
	add a,e			;4722
	jp nc,L_4729		;4723
	inc (ix+01fh)		;4726
L_4729:
	djnz L_4722		;4729
L_472B:
	ld (ix+004h),a		;472b
	ld c,a			;472e
	push bc			;472f
	ld (ix+029h),004h		;4730
	ld bc,00000h		;4734
	ld e,000h		;4737
	ld d,(ix+026h)		;4739
L_473C:
	srl d		;473c
	jp nc,L_4749		;473e
	ld a,(ix+004h)		;4741
	add a,b			;4744
	ld b,a			;4745
	ld a,e			;4746
	adc a,c			;4747
	ld c,a			;4748
L_4749:
	sla (ix+004h)		;4749
	rl e		;474d
	dec (ix+029h)		;474f
	jp nz,L_473C		;4752
	srl c		;4755
	rr b		;4757
	srl c		;4759
	rr b		;475b
	srl c		;475d
	rr b		;475f
	srl c		;4761
	rr b		;4763
	ld (ix+029h),b		;4765
	pop bc			;4768
	ld (ix+004h),c		;4769
	ld a,(hl)			;476c
	and 0f0h		;476d
	rrca			;476f
	rrca			;4770
	rrca			;4771
	rrca			;4772
	inc hl			;4773
	ld (ix+002h),l		;4774
	ld (ix+003h),h		;4777
	bit 7,(ix+00bh)		;477a
	ret nz			;477e
	cp 00ch		;477f
	jp nc,L_491D		;4781
	ld hl,04922h		;4784
	ld e,a			;4787
	ld d,000h		;4788
	add hl,de			;478a
	ld l,(hl)			;478b
	ld h,000h		;478c
	ld a,(ix+017h)		;478e
	or a			;4791
	jp z,L_4799		;4792
	ld b,a			;4795
L_4796:
	add hl,hl			;4796
	djnz L_4796		;4797
L_4799:
	bit 4,(ix+03ah)		;4799
	jp z,L_47D9		;479d
	bit 3,(ix+03ah)		;47a0
	jp z,L_47AE		;47a4
	res 3,(ix+03ah)		;47a7
	jp L_47D9		;47ab
L_47AE:
	ld e,(ix+011h)		;47ae
	ld d,(ix+012h)		;47b1
	ld a,h			;47b4
	cp d			;47b5
	jp c,L_47D5		;47b6
	jp z,L_47C3		;47b9
L_47BC:
	set 7,(ix+03ah)		;47bc
	jp L_47D9		;47c0
L_47C3:
	ld a,l			;47c3
	cp e			;47c4
	jp c,L_47D5		;47c5
	jp z,L_47CE		;47c8
	jp L_47BC		;47cb
L_47CE:
	bit 2,(ix+03ah)		;47ce
	jp nz,L_47BC		;47d2
L_47D5:
	res 7,(ix+03ah)		;47d5
L_47D9:
	ld (ix+011h),l		;47d9
	ld (ix+012h),h		;47dc
	bit 1,(ix+010h)		;47df
	jp z,L_480D		;47e3
	ld a,(ix+036h)		;47e6
	bit 7,a		;47e9
	jp nz,L_47FD		;47eb
	add a,(ix+011h)		;47ee
	ld (ix+011h),a		;47f1
	jp nc,L_480D		;47f4
	inc (ix+012h)		;47f7
	jp L_480D		;47fa
L_47FD:
	res 7,a		;47fd
	ld c,a			;47ff
	ld a,(ix+011h)		;4800
	sub c			;4803
	ld (ix+011h),a		;4804
	jp nc,L_480D		;4807
	dec (ix+012h)		;480a
L_480D:
	set 1,(ix+00fh)		;480d
	ld e,(ix+011h)		;4811
	ld d,(ix+012h)		;4814
	ld (ix+00ch),e		;4817
	ld (ix+00dh),d		;481a
	bit 5,(ix+03ah)		;481d
	jp z,L_484D		;4821
	res 6,(ix+03ah)		;4824
	ld l,(ix+011h)		;4828
	ld h,(ix+012h)		;482b
	ld b,(ix+038h)		;482e
	ld d,000h		;4831
	ld e,(ix+037h)		;4833
	bit 7,(ix+03ah)		;4836
	jp nz,L_4843		;483a
L_483D:
	add hl,de			;483d
	djnz L_483D		;483e
	jp L_4847		;4840
L_4843:
	sbc hl,de		;4843
	djnz L_4843		;4845
L_4847:
	ld (ix+00ch),l		;4847
	ld (ix+00dh),h		;484a
L_484D:
	res 0,(ix+03ah)		;484d
	bit 7,(ix+031h)		;4851
	jp z,L_4870		;4855
	ld a,(ix+032h)		;4858
	inc a			;485b
	ld (ix+030h),a		;485c
	xor a			;485f
	ld (ix+02fh),a		;4860
	ld (ix+034h),a		;4863
	ld (ix+035h),a		;4866
	ld a,(ix+032h)		;4869
	or a			;486c
	call z,L_4B0A		;486d
L_4870:
	ld a,(04244h)		;4870
	cp 010h		;4873
	jp nz,L_48B5		;4875
	ld a,(0428bh)		;4878
	bit 0,a		;487b
	jp z,L_48B5		;487d
	ld a,(0428bh)		;4880
	bit 6,a		;4883
	jp z,L_488F		;4885
	bit 7,a		;4888
	jp nz,L_48B5		;488a
	set 7,a		;488d
L_488F:
	res 1,a		;488f
	res 5,a		;4891
	ld (0428bh),a		;4893
	ld a,(0428ah)		;4896
	ld (04289h),a		;4899
	ld a,(04288h)		;489c
	ld (04287h),a		;489f
	set 7,(ix+02bh)		;48a2
	ld hl,04283h		;48a6
	ld e,(hl)			;48a9
	inc hl			;48aa
	ld d,(hl)			;48ab
	ex de,hl			;48ac
	ld de,04263h		;48ad
	ld bc,00020h		;48b0
	ldir		;48b3
L_48B5:
	ld a,(ix+03bh)		;48b5
	bit 4,a		;48b8
	jp z,L_48CF		;48ba
	and 01fh		;48bd
	ld (ix+03bh),a		;48bf
	ld a,(ix+02ah)		;48c2
	or a			;48c5
	jp nz,L_48CF		;48c6
	ld a,(ix+03ch)		;48c9
	call L_52B5		;48cc
L_48CF:
	ld a,(ix+02ah)		;48cf
	or a			;48d2
	jp z,L_48EA		;48d3
	ld (ix+022h),000h		;48d6
	ld (ix+023h),000h		;48da
	ld (ix+024h),000h		;48de
	call L_4CD2		;48e2
	res 7,(ix+02ah)		;48e5
	ret			;48e9
L_48EA:
	res 2,(ix+02bh)		;48ea
	res 3,(ix+02bh)		;48ee
	ld (ix+025h),000h		;48f2
	ld (ix+024h),000h		;48f6
	ld e,(ix+016h)		;48fa
	ld a,(04240h)		;48fd
	and 001h		;4900
	call nz,L_4F3E		;4902
	ld (ix+013h),e		;4905
	ld (ix+00eh),e		;4908
	bit 5,(ix+02bh)		;490b
	ret z			;490f
	set 1,(ix+02bh)		;4910
	ld a,(ix+02eh)		;4914
	and 00fh		;4917
	ld (ix+00eh),a		;4919
	ret			;491c
L_491D:
	res 1,(ix+00fh)		;491d
	ret			;4921

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4922..0x492f  (13 bytes)
DATA_4922:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h,035h	; 4922  jd^YTOJFB?.85

; ======================================================================
; CODIGO 0x492f..0x4fd6  (1703 bytes)
; ======================================================================


L_492F:
	ld a,(ix+00fh)		;492f
	and 003h		;4932
	jp z,L_499B		;4934
	cp 001h		;4937
	jp z,L_4977		;4939
	ld a,(hl)			;493c
	bit 6,(ix+010h)		;493d
	jp nz,L_4961		;4941
	bit 5,(ix+010h)		;4944
	jp nz,L_4967		;4948
	and 0f0h		;494b
	ld e,a			;494d
	xor (hl)			;494e
	ld d,a			;494f
	inc hl			;4950
	ld a,(hl)			;4951
	ld (ix+00ch),a		;4952
	ld (ix+00dh),d		;4955
	ld a,e			;4958
	rrca			;4959
	rrca			;495a
	rrca			;495b
	rrca			;495c
	ld e,a			;495d
	jp L_497B		;495e
L_4961:
	ld (ix+00ch),a		;4961
	jp L_499B		;4964
L_4967:
	and 0f0h		;4967
	rrca			;4969
	rrca			;496a
	rrca			;496b
	rrca			;496c
	ld e,a			;496d
	ld a,(hl)			;496e
	and 00fh		;496f
	ld (ix+00dh),a		;4971
	jp L_497B		;4974
L_4977:
	ld a,(hl)			;4977
	and 00fh		;4978
	ld e,a			;497a
L_497B:
	ld a,(04244h)		;497b
	cp 008h		;497e
	jp nc,L_498C		;4980
	bit 2,(ix+00fh)		;4983
	jp z,L_498C		;4987
	ld e,010h		;498a
L_498C:
	inc e			;498c
	inc e			;498d
	ld a,(04240h)		;498e
	and 001h		;4991
	push hl			;4993
	call nz,L_4F3E		;4994
	pop hl			;4997
	ld (ix+00eh),e		;4998
L_499B:
	bit 7,(ix+00bh)		;499b
	ret nz			;499f
	inc hl			;49a0
	ld (ix+002h),l		;49a1
	ld (ix+003h),h		;49a4
	ld a,(ix+014h)		;49a7
	ld (ix+004h),a		;49aa
	ret			;49ad
L_49AE:
	set 7,(ix+00bh)		;49ae
	call L_4717		;49b2
	ld b,a			;49b5
	call L_49E5		;49b6
	ld a,b			;49b9
	add a,a			;49ba
	ld e,a			;49bb
	ld d,000h		;49bc
	add hl,de			;49be
	ld e,(hl)			;49bf
	inc hl			;49c0
	ld d,(hl)			;49c1
	ex de,hl			;49c2
	ld a,(hl)			;49c3
L_49C4:
	set 1,(ix+00bh)		;49c4
	call L_46F6		;49c8
	res 1,(ix+00bh)		;49cb
	res 7,(ix+00bh)		;49cf
	ld a,(ix+014h)		;49d3
	ld (ix+01ah),a		;49d6
	inc hl			;49d9
	ld (ix+018h),l		;49da
	ld (ix+019h),h		;49dd
	set 0,(ix+010h)		;49e0
	ret			;49e4
L_49E5:
	bit 3,(ix+00bh)		;49e5
	jp nz,L_4A02		;49e9
	bit 4,(ix+00bh)		;49ec
	jp nz,L_4A11		;49f0
	ld a,(ix+017h)		;49f3
	or a			;49f6
	jp nz,L_49FE		;49f7
	ld hl,05739h		;49fa
	ret			;49fd
L_49FE:
	ld hl,05751h		;49fe
	ret			;4a01
L_4A02:
	ld a,(ix+017h)		;4a02
	or a			;4a05
	jp nz,L_4A0D		;4a06
	ld hl,05739h		;4a09
	ret			;4a0c
L_4A0D:
	ld hl,05751h		;4a0d
	ret			;4a10
L_4A11:
	ld a,(ix+017h)		;4a11
	or a			;4a14
	jp nz,L_4A1C		;4a15
	ld hl,05739h		;4a18
	ret			;4a1b
L_4A1C:
	ld hl,05751h		;4a1c
	ret			;4a1f
L_4A20:
	bit 1,(ix+00bh)		;4a20
	ret nz			;4a24
	bit 0,(ix+010h)		;4a25
	jp nz,L_4A65		;4a29
	bit 5,(ix+03ah)		;4a2c
	call nz,L_4A8E		;4a30
	bit 0,(ix+03ah)		;4a33
	call nz,L_4AD8		;4a37
	bit 7,(ix+031h)		;4a3a
	call nz,L_4B03		;4a3e
	ld a,(ix+02ah)		;4a41
	or a			;4a44
	call nz,L_4CB5		;4a45
	ld a,(ix+02ah)		;4a48
	or a			;4a4b
	jp nz,L_4A56		;4a4c
	bit 0,(ix+02bh)		;4a4f
	call nz,L_4BD3		;4a53
L_4A56:
	ld a,(04244h)		;4a56
	cp 010h		;4a59
	ret nz			;4a5b
	ld a,(0428bh)		;4a5c
	bit 0,a		;4a5f
	call nz,L_4DB4		;4a61
	ret			;4a64
L_4A65:
	dec (ix+01ah)		;4a65
	ret nz			;4a68
	ld l,(ix+018h)		;4a69
	ld h,(ix+019h)		;4a6c
	ld a,(hl)			;4a6f
	cp 0ffh		;4a70
	jp z,L_4A7D		;4a72
	set 7,(ix+00bh)		;4a75
	call L_49C4		;4a79
	ret			;4a7c
L_4A7D:
	res 0,(ix+010h)		;4a7d
	xor a			;4a81
	ld (ix+00eh),a		;4a82
	ld a,(ix+00fh)		;4a85
	and 0f0h		;4a88
	ld (ix+00fh),a		;4a8a
	ret			;4a8d
L_4A8E:
	bit 6,(ix+03ah)		;4a8e
	ret nz			;4a92
	bit 7,(ix+03ah)		;4a93
	jp nz,L_4AAB		;4a97
	ld a,(ix+00ch)		;4a9a
	ld h,(ix+00dh)		;4a9d
	sbc a,(ix+037h)		;4aa0
	ld l,a			;4aa3
	jp nc,L_4AB7		;4aa4
	dec h			;4aa7
	jp L_4AB7		;4aa8
L_4AAB:
	ld l,(ix+00ch)		;4aab
	ld h,(ix+00dh)		;4aae
	ld d,000h		;4ab1
	ld e,(ix+037h)		;4ab3
	add hl,de			;4ab6
L_4AB7:
	ld (ix+00ch),l		;4ab7
	ld (ix+00dh),h		;4aba
	dec (ix+038h)		;4abd
	ret nz			;4ac0
	set 6,(ix+03ah)		;4ac1
	ld l,(ix+011h)		;4ac5
	ld h,(ix+012h)		;4ac8
	ld (ix+00ch),l		;4acb
	ld (ix+00dh),h		;4ace
	ld a,(ix+039h)		;4ad1
	ld (ix+038h),a		;4ad4
	ret			;4ad7
L_4AD8:
	bit 7,(ix+03ah)		;4ad8
	jp nz,L_4AF0		;4adc
	ld a,(ix+00ch)		;4adf
	ld h,(ix+00dh)		;4ae2
	sbc a,(ix+037h)		;4ae5
	ld l,a			;4ae8
	jp nc,L_4AFC		;4ae9
	dec h			;4aec
	jp L_4AFC		;4aed
L_4AF0:
	ld l,(ix+00ch)		;4af0
	ld h,(ix+00dh)		;4af3
	ld d,000h		;4af6
	ld e,(ix+037h)		;4af8
	add hl,de			;4afb
L_4AFC:
	ld (ix+00ch),l		;4afc
	ld (ix+00dh),h		;4aff
	ret			;4b02
L_4B03:
	dec (ix+030h)		;4b03
	ret nz			;4b06
	inc (ix+030h)		;4b07
L_4B0A:
	push hl			;4b0a
	ld a,(ix+031h)		;4b0b
	and 07fh		;4b0e
	add a,a			;4b10
	ld hl,06497h		;4b11
	add a,l			;4b14
	ld l,a			;4b15
	jp nc,L_4B1A		;4b16
	inc h			;4b19
L_4B1A:
	ld e,(hl)			;4b1a
	inc hl			;4b1b
	ld d,(hl)			;4b1c
	ex de,hl			;4b1d
	ld e,(ix+02fh)		;4b1e
	ld d,000h		;4b21
	add hl,de			;4b23
	ld a,(hl)			;4b24
	ld (04262h),a		;4b25
	ex de,hl			;4b28
	pop hl			;4b29
	cp 0f5h		;4b2a
	jp nc,L_4B95		;4b2c
	srl a		;4b2f
	srl a		;4b31
	srl a		;4b33
	srl a		;4b35
	ld (ix+030h),a		;4b37
	inc (ix+02fh)		;4b3a
	ld a,(04262h)		;4b3d
	and 00fh		;4b40
	bit 3,a		;4b42
	jp nz,L_4B51		;4b44
	call L_4B5F		;4b47
	call L_4B70		;4b4a
	call L_4B80		;4b4d
	ret			;4b50
L_4B51:
	ld c,a			;4b51
	ld a,010h		;4b52
	sub c			;4b54
	call L_4B5F		;4b55
	call L_4B78		;4b58
	call L_4B80		;4b5b
	ret			;4b5e
L_4B5F:
	ld c,(ix+033h)		;4b5f
	ld d,a			;4b62
L_4B63:
	dec c			;4b63
	jp z,L_4B6B		;4b64
	add a,d			;4b67
	jp L_4B63		;4b68
L_4B6B:
	ld c,a			;4b6b
	ld d,(ix+012h)		;4b6c
	ret			;4b6f
L_4B70:
	ld a,c			;4b70
	add a,(ix+011h)		;4b71
	ld e,a			;4b74
	ret nc			;4b75
	inc d			;4b76
	ret			;4b77
L_4B78:
	ld a,(ix+011h)		;4b78
	sub c			;4b7b
	ld e,a			;4b7c
	ret nc			;4b7d
	dec d			;4b7e
	ret			;4b7f
L_4B80:
	ld a,(ix+03ah)		;4b80
	bit 0,a		;4b83
	ret nz			;4b85
	bit 5,a		;4b86
	jp z,L_4B8E		;4b88
	bit 6,a		;4b8b
	ret z			;4b8d
L_4B8E:
	ld (ix+00ch),e		;4b8e
	ld (ix+00dh),d		;4b91
	ret			;4b94
L_4B95:
	cp 0fbh		;4b95
	jp z,L_4BA9		;4b97
	jp nc,L_4BCE		;4b9a
	inc (ix+02fh)		;4b9d
	ld a,(ix+02fh)		;4ba0
	ld (ix+034h),a		;4ba3
	jp L_4B0A		;4ba6
L_4BA9:
	inc de			;4ba9
	inc (ix+024h)		;4baa
	ld a,(de)			;4bad
	cp (ix+035h)		;4bae
	jp nz,L_4BC5		;4bb1
	ld (ix+035h),000h		;4bb4
	ld (ix+034h),000h		;4bb8
	inc (ix+02fh)		;4bbc
	inc (ix+02fh)		;4bbf
	jp L_4B0A		;4bc2
L_4BC5:
	ld a,(ix+034h)		;4bc5
	ld (ix+02fh),a		;4bc8
	jp L_4B0A		;4bcb
L_4BCE:
	ld (ix+030h),0ffh		;4bce
	ret			;4bd2
L_4BD3:
	bit 2,(ix+00fh)		;4bd3
	ret nz			;4bd7
	call L_4BDF		;4bd8
	ld (ix+00eh),e		;4bdb
	ret			;4bde
L_4BDF:
	ld e,(ix+00eh)		;4bdf
	inc (ix+025h)		;4be2
	ld b,(ix+025h)		;4be5
	ld a,(ix+026h)		;4be8
	or a			;4beb
	jp z,L_4BF8		;4bec
	ld a,(ix+029h)		;4bef
	cp (ix+004h)		;4bf2
	jp nc,L_4C8D		;4bf5
L_4BF8:
	bit 3,(ix+02bh)		;4bf8
	jp nz,L_4C3B		;4bfc
	bit 1,(ix+02bh)		;4bff
	jp z,L_4C28		;4c03
	dec (ix+02dh)		;4c06
	ret nz			;4c09
	ld a,(ix+02eh)		;4c0a
	and 0f0h		;4c0d
	rrca			;4c0f
	rrca			;4c10
	rrca			;4c11
	rrca			;4c12
	ld (ix+02dh),a		;4c13
	inc e			;4c16
	ld a,e			;4c17
	cp (ix+013h)		;4c18
	ret c			;4c1b
	res 1,(ix+02bh)		;4c1c
	ld e,(ix+013h)		;4c20
	ld (ix+025h),000h		;4c23
	ret			;4c27
L_4C28:
	dec e			;4c28
	call L_4C94		;4c29
	ld a,(ix+02ch)		;4c2c
	cp b			;4c2f
	ret nc			;4c30
	ld (ix+025h),001h		;4c31
	ld b,001h		;4c35
	set 3,(ix+02bh)		;4c37
L_4C3B:
	bit 2,(ix+02bh)		;4c3b
	jp nz,L_4CA0		;4c3f
	ld a,(ix+022h)		;4c42
	or a			;4c45
	jp z,L_4C7F		;4c46
	bit 4,(ix+03bh)		;4c49
	jp z,L_4C61		;4c4d
	bit 5,(ix+03bh)		;4c50
	jp nz,L_4C61		;4c54
	set 5,(ix+03bh)		;4c57
	ld a,(ix+03dh)		;4c5b
	call L_52B5		;4c5e
L_4C61:
	bit 4,(ix+02bh)		;4c61
	jp nz,L_4C84		;4c65
	ld a,b			;4c68
	cp (ix+022h)		;4c69
	ret nz			;4c6c
	dec e			;4c6d
L_4C6E:
	call L_4C94		;4c6e
	ld (ix+025h),000h		;4c71
	inc (ix+024h)		;4c75
	ld a,(ix+024h)		;4c78
	cp (ix+023h)		;4c7b
	ret nz			;4c7e
L_4C7F:
	set 2,(ix+02bh)		;4c7f
	ret			;4c83
L_4C84:
	ld d,(ix+022h)		;4c84
	ld a,e			;4c87
	sub d			;4c88
	ld e,a			;4c89
	jp L_4C6E		;4c8a
L_4C8D:
	call L_4D63		;4c8d
	ld e,(ix+00eh)		;4c90
	ret			;4c93
L_4C94:
	jp m,L_4C9C		;4c94
	ld a,e			;4c97
	cp (ix+021h)		;4c98
	ret nc			;4c9b
L_4C9C:
	ld e,(ix+021h)		;4c9c
	ret			;4c9f
L_4CA0:
	bit 4,(ix+03bh)		;4ca0
	ret z			;4ca4
	bit 6,(ix+03bh)		;4ca5
	ret nz			;4ca9
	set 6,(ix+03bh)		;4caa
	ld a,(ix+03eh)		;4cae
	call L_52B5		;4cb1
	ret			;4cb4
L_4CB5:
	ld a,(ix+026h)		;4cb5
	or a			;4cb8
	jp z,L_4CC5		;4cb9
	ld a,(ix+029h)		;4cbc
	cp (ix+004h)		;4cbf
	jp nc,L_4D5F		;4cc2
L_4CC5:
	bit 7,(ix+02ah)		;4cc5
	ret nz			;4cc9
	dec (ix+025h)		;4cca
	ret nz			;4ccd
	res 7,(ix+02ah)		;4cce
L_4CD2:
	push hl			;4cd2
	ld a,(ix+02ah)		;4cd3
	and 07fh		;4cd6
	add a,a			;4cd8
	ld hl,06450h		;4cd9
	add a,l			;4cdc
	ld l,a			;4cdd
	jp nc,L_4CE2		;4cde
	inc h			;4ce1
L_4CE2:
	ld e,(hl)			;4ce2
	inc hl			;4ce3
	ld d,(hl)			;4ce4
	ex de,hl			;4ce5
	ld e,(ix+022h)		;4ce6
	ld d,000h		;4ce9
	add hl,de			;4ceb
	ld a,(hl)			;4cec
	ld (04262h),a		;4ced
	ex de,hl			;4cf0
	pop hl			;4cf1
	cp 0f5h		;4cf2
	jp nc,L_4D21		;4cf4
	srl a		;4cf7
	srl a		;4cf9
	srl a		;4cfb
	srl a		;4cfd
	ld (ix+025h),a		;4cff
	inc (ix+022h)		;4d02
	ld a,(04262h)		;4d05
	and 00fh		;4d08
	or a			;4d0a
	sbc a,(ix+016h)		;4d0b
L_4D0E:
	jp c,L_4D1C		;4d0e
	ld b,(ix+021h)		;4d11
	cp b			;4d14
	jp nc,L_4D1D		;4d15
	ld (ix+00eh),b		;4d18
	ret			;4d1b
L_4D1C:
	xor a			;4d1c
L_4D1D:
	ld (ix+00eh),a		;4d1d
	ret			;4d20
L_4D21:
	cp 0fbh		;4d21
	jp z,L_4D35		;4d23
	jp nc,L_4D5A		;4d26
	inc (ix+022h)		;4d29
	ld a,(ix+022h)		;4d2c
	ld (ix+023h),a		;4d2f
	jp L_4CD2		;4d32
L_4D35:
	inc de			;4d35
	inc (ix+024h)		;4d36
	ld a,(de)			;4d39
	cp (ix+024h)		;4d3a
	jp nz,L_4D51		;4d3d
	ld (ix+024h),000h		;4d40
	ld (ix+023h),000h		;4d44
	inc (ix+022h)		;4d48
	inc (ix+022h)		;4d4b
	jp L_4CD2		;4d4e
L_4D51:
	ld a,(ix+023h)		;4d51
	ld (ix+022h),a		;4d54
	jp L_4CD2		;4d57
L_4D5A:
	set 7,(ix+02ah)		;4d5a
	ret			;4d5e
L_4D5F:
	res 7,(ix+02ah)		;4d5f
L_4D63:
	bit 1,(ix+03ah)		;4d63
	jp z,L_4D6E		;4d67
	set 0,(ix+03ah)		;4d6a
L_4D6E:
	bit 4,(ix+03bh)		;4d6e
	jp z,L_4D86		;4d72
	bit 7,(ix+03bh)		;4d75
	jp nz,L_4D86		;4d79
	set 7,(ix+03bh)		;4d7c
	ld a,(ix+03fh)		;4d80
	call L_52B5		;4d83
L_4D86:
	ld a,(ix+028h)		;4d86
	and 0f0h		;4d89
	jp nz,L_4D97		;4d8b
	ld a,(ix+028h)		;4d8e
	and 00fh		;4d91
	ld (ix+00eh),a		;4d93
	ret			;4d96
L_4D97:
	dec (ix+027h)		;4d97
	ret nz			;4d9a
	ld a,(ix+028h)		;4d9b
	and 0f0h		;4d9e
	rrca			;4da0
	rrca			;4da1
	rrca			;4da2
	rrca			;4da3
	ld (ix+027h),a		;4da4
	ld a,(ix+028h)		;4da7
	and 00fh		;4daa
	ld b,a			;4dac
	ld a,(ix+00eh)		;4dad
	sub b			;4db0
	jp L_4D0E		;4db1
L_4DB4:
	ld a,(0428bh)		;4db4
	bit 1,a		;4db7
	ret nz			;4db9
	ld a,(04289h)		;4dba
	dec a			;4dbd
	ld (04289h),a		;4dbe
	ret nz			;4dc1
	ld a,(0428ah)		;4dc2
	ld (04289h),a		;4dc5
	set 7,(ix+02bh)		;4dc8
	ld a,(04288h)		;4dcc
	or a			;4dcf
	jp z,L_4E97		;4dd0
	cp 00fh		;4dd3
	jp z,L_4EAF		;4dd5
	ld a,(04287h)		;4dd8
	inc a			;4ddb
	ld (04287h),a		;4ddc
	cp 010h		;4ddf
	jp z,L_4DFD		;4de1
	ld a,(0428bh)		;4de4
	bit 2,a		;4de7
	jp z,L_4DF7		;4de9
	bit 5,a		;4dec
	jp z,L_4DF7		;4dee
	ld hl,04283h		;4df1
	jp L_4E2C		;4df4
L_4DF7:
	ld hl,04285h		;4df7
	jp L_4E2C		;4dfa
L_4DFD:
	ld a,(0428bh)		;4dfd
	bit 2,a		;4e00
	jp z,L_4EAF		;4e02
	ld a,(04288h)		;4e05
	ld (04287h),a		;4e08
	ld a,(0428bh)		;4e0b
	bit 5,a		;4e0e
	jp z,L_4E21		;4e10
	call L_4E9F		;4e13
	ld hl,04285h		;4e16
	res 5,a		;4e19
	ld (0428bh),a		;4e1b
	jp L_4E2C		;4e1e
L_4E21:
	call L_4EB7		;4e21
	ld hl,04283h		;4e24
	set 5,a		;4e27
	ld (0428bh),a		;4e29
L_4E2C:
	push ix		;4e2c
	ld ix,04263h		;4e2e
	ld e,(hl)			;4e32
	inc hl			;4e33
	ld d,(hl)			;4e34
	ld hl,04263h		;4e35
	ld b,020h		;4e38
L_4E3A:
	ld a,(hl)			;4e3a
	add a,080h		;4e3b
	ld c,a			;4e3d
	ld a,(de)			;4e3e
	add a,080h		;4e3f
	cp c			;4e41
	jp z,L_4E83		;4e42
	ld (ix+000h),c		;4e45
	jp c,L_4E66		;4e48
	sub c			;4e4b
	call L_4E8C		;4e4c
	push bc			;4e4f
	ld c,a			;4e50
	ld a,(04288h)		;4e51
	ld b,a			;4e54
	ld a,c			;4e55
L_4E56:
	add a,a			;4e56
	djnz L_4E56		;4e57
	pop bc			;4e59
	add a,(ix+000h)		;4e5a
	ld c,080h		;4e5d
	sub c			;4e5f
	ld (ix+000h),a		;4e60
	jp L_4E83		;4e63
L_4E66:
	sub c			;4e66
	ld c,a			;4e67
	xor a			;4e68
	sub c			;4e69
	call L_4E8C		;4e6a
	push bc			;4e6d
	ld c,a			;4e6e
	ld a,(04288h)		;4e6f
	ld b,a			;4e72
	ld a,c			;4e73
L_4E74:
	add a,a			;4e74
	djnz L_4E74		;4e75
	pop bc			;4e77
	ld c,a			;4e78
	ld a,(ix+000h)		;4e79
	sub c			;4e7c
	ld c,080h		;4e7d
	sub c			;4e7f
	ld (ix+000h),a		;4e80
L_4E83:
	inc hl			;4e83
	inc de			;4e84
	inc ix		;4e85
	djnz L_4E3A		;4e87
	pop ix		;4e89
	ret			;4e8b
L_4E8C:
	and 0f0h		;4e8c
	rrca			;4e8e
	rrca			;4e8f
	rrca			;4e90
	rrca			;4e91
	or a			;4e92
	ret nz			;4e93
	ld a,001h		;4e94
	ret			;4e96
L_4E97:
	ld a,(0428bh)		;4e97
	set 1,a		;4e9a
	ld (0428bh),a		;4e9c
L_4E9F:
	ld hl,04283h		;4e9f
	ld e,(hl)			;4ea2
	inc hl			;4ea3
	ld d,(hl)			;4ea4
	ex de,hl			;4ea5
	ld de,04263h		;4ea6
	ld bc,00020h		;4ea9
	ldir		;4eac
	ret			;4eae
L_4EAF:
	ld a,(0428bh)		;4eaf
	set 1,a		;4eb2
	ld (0428bh),a		;4eb4
L_4EB7:
	ld hl,04285h		;4eb7
	ld e,(hl)			;4eba
	inc hl			;4ebb
	ld d,(hl)			;4ebc
	ex de,hl			;4ebd
	ld de,04263h		;4ebe
	ld bc,00020h		;4ec1
	ldir		;4ec4
	ret			;4ec6
L_4EC7:
	ld hl,04241h		;4ec7
	inc (hl)			;4eca
	ld a,(hl)			;4ecb
	cp 025h		;4ecc
	ret nz			;4ece
	ld (hl),000h		;4ecf
	inc hl			;4ed1
	inc (hl)			;4ed2
	ld a,(hl)			;4ed3
	cp 00fh		;4ed4
	ret nz			;4ed6
	ld a,(04240h)		;4ed7
	bit 7,a		;4eda
	jp nz,L_4F2C		;4edc
	bit 6,a		;4edf
	jp nz,L_4F05		;4ee1
	bit 4,a		;4ee4
	jp nz,L_4EF7		;4ee6
	ld ix,04080h		;4ee9
	call L_4F77		;4eed
	ld ix,040c0h		;4ef0
	call L_4F77		;4ef4
L_4EF7:
	ld ix,04000h		;4ef7
	call L_4F77		;4efb
	ld ix,04180h		;4efe
	call L_4F77		;4f02
L_4F05:
	ld ix,04000h		;4f05
	call L_4F77		;4f09
	ld ix,04040h		;4f0c
	call L_4F77		;4f10
	ld ix,04100h		;4f13
	call L_4F77		;4f17
	ld ix,04140h		;4f1a
	call L_4F77		;4f1e
	ld ix,041c0h		;4f21
	call L_4F77		;4f25
	call L_4527		;4f28
	ret			;4f2b
L_4F2C:
	ld ix,04080h		;4f2c
	call L_4F77		;4f30
	ld ix,040c0h		;4f33
	call L_4F77		;4f37
	call L_4527		;4f3a
	ret			;4f3d
L_4F3E:
	ld hl,04240h		;4f3e
	bit 5,(hl)		;4f41
	jp nz,L_4F62		;4f43
	ld a,(04244h)		;4f46
	bit 7,(hl)		;4f49
	jp nz,L_4F59		;4f4b
	bit 6,(hl)		;4f4e
	jp nz,L_4F5F		;4f50
	and 0f3h		;4f53
	ret z			;4f55
	jp L_4F62		;4f56
L_4F59:
	and 00ch		;4f59
	ret z			;4f5b
	jp L_4F62		;4f5c
L_4F5F:
	and 0b3h		;4f5f
	ret z			;4f61
L_4F62:
	bit 2,(ix+00fh)		;4f62
	jp nz,L_4F74		;4f66
	ld a,(04242h)		;4f69
	ld b,a			;4f6c
	ld a,e			;4f6d
	sub b			;4f6e
	ld e,000h		;4f6f
	ret m			;4f71
	ld e,a			;4f72
	ret			;4f73
L_4F74:
	ld e,000h		;4f74
	ret			;4f76
L_4F77:
	ld a,(04244h)		;4f77
	cp 040h		;4f7a
	jp nz,L_4F84		;4f7c
	ld a,001h		;4f7f
	ld (0dd18h),a		;4f81   ; 0xDD18 nombre_jugador+7 = A (el nombre del jugador (orden de texto 0x04), acabado en 0xFF)
L_4F84:
	xor a			;4f84
	ld (ix+000h),a		;4f85
	ld (ix+001h),a		;4f88
	ld (ix+005h),a		;4f8b
	ld (ix+006h),a		;4f8e
	ld (ix+00ch),a		;4f91
	ld (ix+00dh),a		;4f94
	ld (ix+00eh),a		;4f97
	ld (ix+00fh),a		;4f9a
	ld (ix+010h),a		;4f9d
	ld (ix+02bh),a		;4fa0
	ld a,(04244h)		;4fa3
	cp 008h		;4fa6
	ret nc			;4fa8
	cp 004h		;4fa9
	ld hl,04247h		;4fab
	jp nz,L_4FC0		;4fae
	res 0,(hl)		;4fb1
	res 1,(hl)		;4fb3
	bit 3,(hl)		;4fb5
	ret z			;4fb7
	bit 2,(hl)		;4fb8
	ret z			;4fba
	set 2,(hl)		;4fbb
	res 3,(hl)		;4fbd
	ret			;4fbf
L_4FC0:
	res 2,(hl)		;4fc0
	res 3,(hl)		;4fc2
	ret			;4fc4
L_4FC5:
	sub 0d0h		;4fc5
	ld hl,04fd6h		;4fc7
	add a,a			;4fca
	add a,l			;4fcb
	ld l,a			;4fcc
	jp nc,L_4FD1		;4fcd
	inc h			;4fd0
L_4FD1:
	ld a,(hl)			;4fd1
	inc hl			;4fd2
	ld h,(hl)			;4fd3
	ld l,a			;4fd4
	jp (hl)			;4fd5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x4fd6..0x5034  (94 bytes)
DATA_4FD6:
	defb 034h,050h,034h,050h,034h,050h,034h,050h,034h,050h,034h,050h,03bh,050h,04dh,050h	; 4fd6  4P4P4P4P4P4P.PMP
	defb 054h,050h,059h,050h,06eh,050h,083h,050h,089h,050h,08eh,050h,093h,050h,0b8h,050h	; 4fe6  TPYPnP.P.P.P.P.P
	defb 0bdh,050h,0d2h,050h,0bdh,050h,0d2h,050h,0f1h,050h,01bh,051h,02bh,051h,037h,051h	; 4ff6  .P.P.P.P.P.Q+Q7Q
	defb 048h,051h,056h,051h,060h,051h,068h,051h,0afh,051h,0b8h,051h,0c7h,051h,0d1h,051h	; 5006  HQVQ`QhQ.Q.Q.Q.Q
	defb 0d6h,051h,00eh,052h,057h,052h,06ch,052h,081h,052h,09ah,052h,0a1h,052h,0a6h,052h	; 5016  .Q.RWRlR.R.R.R.R
	defb 0afh,052h,0cdh,052h,0d7h,052h,0deh,052h,0f7h,052h,014h,053h,017h,053h	; 5026  .R.R.R.R.R.S.S

; ======================================================================
; CODIGO 0x5034..0x5059  (37 bytes)
; ======================================================================


	ld a,(de)			;5034
	and 00fh		;5035
	ld (ix+017h),a		;5037
	ret			;503a
	ld (ix+03ah),020h		;503b
L_503F:
	inc de			;503f
	ld a,(de)			;5040
	ld (ix+037h),a		;5041
	inc de			;5044
	ld a,(de)			;5045
	ld (ix+038h),a		;5046
	ld (ix+039h),a		;5049
	ret			;504c
	ld (ix+03ah),0a0h		;504d
	jp L_503F		;5051
	xor a			;5054
	ld (ix+03ah),a		;5055
	ret			;5058

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5059..0x506e  (21 bytes)
DATA_5059:
	defb 013h,01ah,0feh,0d7h,0cah,067h,050h,0ddh,036h,03ah,038h,0c3h,03fh,050h,0ddh,036h	; 5059  .....gP.6:8.?P.6
	defb 03ah,0bch,0c3h,03fh,050h	; 5069

; ======================================================================
; CODIGO 0x506e..0x5089  (27 bytes)
; ======================================================================


	ld (ix+03ah),002h		;506e
	inc de			;5072
	ld a,(de)			;5073
	cp 0d6h		;5074
	jp z,L_507D		;5076
	set 7,(ix+03ah)		;5079
L_507D:
	inc de			;507d
	ld a,(de)			;507e
	ld (ix+037h),a		;507f
	ret			;5082
	inc de			;5083
	ld a,(de)			;5084
	ld (ix+021h),a		;5085
	ret			;5088

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5089..0x508e  (5 bytes)
DATA_5089:
	defb 0afh,0ddh,077h,021h,0c9h	; 5089

; ======================================================================
; CODIGO 0x508e..0x5093  (5 bytes)
; ======================================================================


	set 6,(ix+010h)		;508e
	ret			;5092

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5093..0x50a3  (16 bytes)
DATA_5093:
	defb 013h,01ah,0ddh,077h,02ah,013h,01ah,0e6h,0f0h,00fh,00fh,00fh,00fh,0ddh,077h,016h	; 5093  ...w*.........w.

; ======================================================================
; CODIGO 0x50a3..0x50b8  (21 bytes)
; ======================================================================


L_50A3:
	ld a,(de)			;50a3
	and 00fh		;50a4
	ld (ix+026h),a		;50a6
	inc de			;50a9
	ld a,(de)			;50aa
	ld (ix+028h),a		;50ab
	and 0f0h		;50ae
	rrca			;50b0
	rrca			;50b1
	rrca			;50b2
	rrca			;50b3
	ld (ix+027h),a		;50b4
	ret			;50b7

; ----------------------------------------------------------------------
; DATOS sin identificar  0x50b8..0x50bd  (5 bytes)
DATA_50B8:
	defb 0ddh,0cbh,010h,0eeh,0c9h	; 50b8

; ======================================================================
; CODIGO 0x50bd..0x5257  (410 bytes)
; ======================================================================


L_50BD:
	res 7,(ix+010h)		;50bd
	ld a,(de)			;50c1
	and 003h		;50c2
	ld (ix+00fh),a		;50c4
	ld b,a			;50c7
	inc de			;50c8
	ld a,(de)			;50c9
	ld (ix+014h),a		;50ca
	ld a,b			;50cd
	or a			;50ce
	ret nz			;50cf
	dec de			;50d0
	ret			;50d1
	ld a,(04244h)		;50d2
	cp 004h		;50d5
	ld a,(04247h)		;50d7
	jp nz,L_50E7		;50da
	set 0,a		;50dd
	res 1,a		;50df
	ld (04247h),a		;50e1
	jp L_50BD		;50e4
L_50E7:
	set 2,a		;50e7
	res 3,a		;50e9
	ld (04247h),a		;50eb
	jp L_50BD		;50ee
	inc de			;50f1
	ld a,(de)			;50f2
	and 01fh		;50f3
	ld b,a			;50f5
	ld a,(04244h)		;50f6
	cp 004h		;50f9
	ld a,b			;50fb
	jp nz,L_510D		;50fc
	ld (04245h),a		;50ff
	ld a,(04247h)		;5102
	set 0,a		;5105
	res 1,a		;5107
	ld (04247h),a		;5109
	ret			;510c
L_510D:
	ld (04246h),a		;510d
	ld a,(04247h)		;5110
	set 2,a		;5113
	res 3,a		;5115
	ld (04247h),a		;5117
	ret			;511a
	inc de			;511b
	res 3,(ix+00fh)		;511c
	ld a,(de)			;5120
	ld (04248h),a		;5121
	ld hl,04247h		;5124
	ld a,(hl)			;5127
	set 5,a		;5128
	ld (hl),a			;512a
	inc de			;512b
	ld a,(de)			;512c
	ld (0424ah),a		;512d
	ld hl,04247h		;5130
	ld a,(hl)			;5133
	set 6,a		;5134
	ld (hl),a			;5136
	inc de			;5137
	ld a,(de)			;5138
	ld (04249h),a		;5139
	ld hl,04247h		;513c
	ld a,(hl)			;513f
	set 7,a		;5140
	ld (hl),a			;5142
	set 2,(ix+00fh)		;5143
	ret			;5147
	ld hl,04247h		;5148
	xor a			;514b
	ld (hl),a			;514c
	ld a,(ix+00fh)		;514d
	and 0f3h		;5150
	ld (ix+00fh),a		;5152
	ret			;5155
	inc de			;5156
	ld a,(de)			;5157
	ld (ix+015h),a		;5158
	xor a			;515b
	ld (ix+01fh),a		;515c
	ret			;515f
	inc de			;5160
	ld a,(de)			;5161
	and 00fh		;5162
	ld (ix+016h),a		;5164
	ret			;5167
	inc de			;5168
	ld (ix+02ah),000h		;5169
	ld a,(ix+02bh)		;516d
	and 080h		;5170
	or 001h		;5172
	ld (ix+02bh),a		;5174
	ld a,(de)			;5177
	and 0f0h		;5178
	rrca			;517a
	rrca			;517b
	rrca			;517c
	rrca			;517d
	cp 008h		;517e
	jp c,L_518D		;5180
	set 1,(ix+02bh)		;5183
	set 5,(ix+02bh)		;5187
	res 3,a		;518b
L_518D:
	ld (ix+02ch),a		;518d
	ld a,(de)			;5190
	and 00fh		;5191
	cp 008h		;5193
	jp c,L_519E		;5195
	set 4,(ix+02bh)		;5198
	res 3,a		;519c
L_519E:
	ld (ix+022h),a		;519e
	inc de			;51a1
	ld a,(de)			;51a2
	and 0f0h		;51a3
	rrca			;51a5
	rrca			;51a6
	rrca			;51a7
	rrca			;51a8
	ld (ix+023h),a		;51a9
	jp L_50A3		;51ac
	ld a,(ix+02bh)		;51af
	and 0c0h		;51b2
	ld (ix+02bh),a		;51b4
	ret			;51b7
	inc de			;51b8
	ld a,(de)			;51b9
	ld (ix+02eh),a		;51ba
	and 0f0h		;51bd
	rrca			;51bf
	rrca			;51c0
	rrca			;51c1
	rrca			;51c2
	ld (ix+02dh),a		;51c3
	ret			;51c6
	inc de			;51c7
	ld a,(de)			;51c8
	ld (ix+036h),a		;51c9
	set 1,(ix+010h)		;51cc
	ret			;51d0
	res 1,(ix+010h)		;51d1
	ret			;51d5
	inc de			;51d6
	ld a,(de)			;51d7
	ld (ix+031h),a		;51d8
	or a			;51db
	ret z			;51dc
	set 7,(ix+031h)		;51dd
	inc de			;51e1
	ld a,(de)			;51e2
	srl a		;51e3
	srl a		;51e5
	srl a		;51e7
	srl a		;51e9
	or a			;51eb
	jp z,L_51FE		;51ec
	dec a			;51ef
	jp z,L_5208		;51f0
	ld c,a			;51f3
	ld a,(ix+00eh)		;51f4
L_51F7:
	add a,(ix+015h)		;51f7
	dec c			;51fa
	jp nz,L_51F7		;51fb
L_51FE:
	ld (ix+032h),a		;51fe
	ld a,(de)			;5201
	and 00fh		;5202
	ld (ix+033h),a		;5204
	ret			;5207
L_5208:
	ld a,(ix+015h)		;5208
	jp L_51FE		;520b
	res 4,(ix+03bh)		;520e
	ld a,001h		;5212
	ld (0428bh),a		;5214
	inc de			;5217
	ld a,(de)			;5218
	bit 7,a		;5219
	jp z,L_5227		;521b
	res 7,a		;521e
	ld c,a			;5220
	ld a,005h		;5221
	ld (0428bh),a		;5223
	ld a,c			;5226
L_5227:
	call L_524E		;5227
	ld a,(hl)			;522a
	ld (04283h),a		;522b
	inc hl			;522e
	ld a,(hl)			;522f
	ld (04284h),a		;5230
	inc de			;5233
	ld a,(de)			;5234
	call L_524E		;5235
	ld a,(hl)			;5238
	ld (04285h),a		;5239
	inc hl			;523c
	ld a,(hl)			;523d
	ld (04286h),a		;523e
	inc de			;5241
	ld a,(de)			;5242
	and 00fh		;5243
	ld (04288h),a		;5245
	inc de			;5248
	ld a,(de)			;5249
	ld (0428ah),a		;524a
	ret			;524d
L_524E:
	ld hl,059feh		;524e
	add a,a			;5251
	add a,l			;5252
	ld l,a			;5253
	ret nc			;5254
	inc h			;5255
	ret			;5256

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5257..0x526c  (21 bytes)
DATA_5257:
	defb 013h,01ah,0b7h,03ah,08bh,042h,0cah,066h,052h,0cbh,0dfh,032h,08bh,042h,0c9h,0cbh	; 5257  ...:.B.fR..2.B..
	defb 09fh,032h,08bh,042h,0c9h	; 5267

; ======================================================================
; CODIGO 0x526c..0x52a6  (58 bytes)
; ======================================================================


	inc de			;526c
	ld a,(de)			;526d
	or a			;526e
	ld a,(0428bh)		;526f
	jp z,L_527B		;5272
	set 6,a		;5275
	ld (0428bh),a		;5277
	ret			;527a
L_527B:
	res 6,a		;527b
	ld (0428bh),a		;527d
	ret			;5280
	set 4,(ix+03bh)		;5281
	inc de			;5285
	ld a,(de)			;5286
	ld (ix+03ch),a		;5287
	inc de			;528a
	ld a,(de)			;528b
	ld (ix+03dh),a		;528c
	inc de			;528f
	ld a,(de)			;5290
	ld (ix+03eh),a		;5291
	inc de			;5294
	ld a,(de)			;5295
	ld (ix+03fh),a		;5296
	ret			;5299
	ld (ix+007h),e		;529a
	ld (ix+008h),d		;529d
	ret			;52a0
	xor a			;52a1
	ld (0428bh),a		;52a2
	ret			;52a5

; ----------------------------------------------------------------------
; DATOS sin identificar  0x52a6..0x52af  (9 bytes)
DATA_52A6:
	defb 0ddh,07eh,010h,0e6h,09fh,0ddh,077h,010h,0c9h	; 52a6  .~....w..

; ======================================================================
; CODIGO 0x52af..0x52f7  (72 bytes)
; ======================================================================


	res 4,(ix+03bh)		;52af
	inc de			;52b3
	ld a,(de)			;52b4
L_52B5:
	set 7,(ix+02bh)		;52b5
	ld hl,059feh		;52b9
	add a,a			;52bc
	add a,l			;52bd
	ld l,a			;52be
	jp nc,L_52C3		;52bf
	inc h			;52c2
L_52C3:
	ld a,(hl)			;52c3
	ld (ix+01bh),a		;52c4
	inc hl			;52c7
	ld a,(hl)			;52c8
	ld (ix+01ch),a		;52c9
	ret			;52cc
	call L_5304		;52cd
	ld (ix+009h),l		;52d0
	ld (ix+00ah),h		;52d3
	ret			;52d6
	ld e,(ix+009h)		;52d7
	ld d,(ix+00ah)		;52da
	ret			;52dd
	inc de			;52de
	ld b,(ix+005h)		;52df
	inc b			;52e2
	ld a,(de)			;52e3
	cp b			;52e4
	jp z,L_52F2		;52e5
	ld (ix+005h),b		;52e8
	ld e,(ix+007h)		;52eb
	ld d,(ix+008h)		;52ee
	ret			;52f1
L_52F2:
	ld (ix+005h),000h		;52f2
	ret			;52f6

; ----------------------------------------------------------------------
; DATOS sin identificar  0x52f7..0x5304  (13 bytes)
DATA_52F7:
	defb 013h,0ddh,046h,006h,004h,01ah,0b8h,0cah,00dh,053h,0ddh,070h,006h	; 52f7  ..F......S.p.

; ======================================================================
; CODIGO 0x5304..0x530d  (9 bytes)
; ======================================================================


L_5304:
	inc de			;5304
	ld a,(de)			;5305
	ld l,a			;5306
	inc de			;5307
	ld a,(de)			;5308
	ld h,a			;5309
	ex de,hl			;530a
	dec de			;530b
	ret			;530c

; ----------------------------------------------------------------------
; DATOS sin identificar  0x530d..0x5314  (7 bytes)
DATA_530D:
	defb 013h,013h,0ddh,036h,006h,000h,0c9h	; 530d

; ======================================================================
; CODIGO 0x5314..0x5434  (288 bytes)
; ======================================================================


	jp L_5304		;5314
	inc de			;5317
	ld b,(ix+00bh)		;5318
	ld a,(de)			;531b
	ld (ix+00bh),a		;531c
	cp 001h		;531f
	ld a,b			;5321
	jp z,L_533C		;5322
	cp 001h		;5325
	ret nz			;5327
	ld a,(ix+010h)		;5328
	ld (ix+01dh),a		;532b
	ld a,(ix+02bh)		;532e
	ld (ix+01eh),a		;5331
	xor a			;5334
	ld (ix+010h),a		;5335
	ld (ix+02bh),a		;5338
	ret			;533b
L_533C:
	cp 001h		;533c
	ret z			;533e
	ld a,(ix+01dh)		;533f
	ld (ix+010h),a		;5342
	ld a,(ix+01eh)		;5345
	ld (ix+02bh),a		;5348
	ret			;534b
L_534C:
	call L_5367		;534c
	call L_537B		;534f
	call L_53AC		;5352
	call L_53D4		;5355
	call L_5401		;5358
	call L_5440		;535b
	call L_5554		;535e
	call L_55AC		;5361
	jp L_564B		;5364
L_5367:
	ld a,(0400fh)		;5367
	bit 0,a		;536a
	ret z			;536c
	ld a,(0408fh)		;536d
	bit 0,a		;5370
	ret z			;5372
	ld hl,0400fh		;5373
	res 1,(hl)		;5376
	res 0,(hl)		;5378
	ret			;537a
L_537B:
	ld b,000h		;537b
	ld c,008h		;537d
	ld hl,0400ch		;537f
	call L_538E		;5382
	ld hl,0404ch		;5385
	call L_538E		;5388
	ld hl,0408ch		;538b
L_538E:
	ld e,(hl)			;538e
	ld a,b			;538f
	call L_5715		;5390
	inc hl			;5393
	inc b			;5394
	ld e,(hl)			;5395
	ld a,b			;5396
	call L_5715		;5397
	inc hl			;539a
	ld e,(hl)			;539b
	ld a,c			;539c
	inc b			;539d
	inc c			;539e
	inc hl			;539f
	bit 3,(hl)		;53a0
	ret nz			;53a2
	call L_5715		;53a3
	bit 2,(hl)		;53a6
	ret z			;53a8
	set 3,(hl)		;53a9
	ret			;53ab
L_53AC:
	ld hl,04247h		;53ac
	bit 0,(hl)		;53af
	jp z,L_53C1		;53b1
	res 0,(hl)		;53b4
	set 1,(hl)		;53b6
	ld a,(04245h)		;53b8
	ld e,a			;53bb
	ld a,006h		;53bc
	jp L_53D1		;53be
L_53C1:
	bit 1,(hl)		;53c1
	ret nz			;53c3
	bit 2,(hl)		;53c4
	ret z			;53c6
	res 2,(hl)		;53c7
	set 3,(hl)		;53c9
	ld a,(04246h)		;53cb
	ld e,a			;53ce
	ld a,006h		;53cf
L_53D1:
	jp L_5715		;53d1
L_53D4:
	ld hl,04247h		;53d4
	bit 7,(hl)		;53d7
	ret z			;53d9
	res 7,(hl)		;53da
	ld a,(04249h)		;53dc
	ld e,a			;53df
	ld a,00bh		;53e0
	call L_5715		;53e2
	bit 6,(hl)		;53e5
	ret z			;53e7
	res 6,(hl)		;53e8
	ld a,(0424ah)		;53ea
	ld e,a			;53ed
	ld a,00ch		;53ee
	call L_5715		;53f0
	bit 5,(hl)		;53f3
	ret z			;53f5
	res 5,(hl)		;53f6
	ld a,(04248h)		;53f8
	ld e,a			;53fb
	ld a,00dh		;53fc
	jp L_5715		;53fe
L_5401:
	ld hl,0400fh		;5401
	ld a,(hl)			;5404
	ld hl,05434h		;5405
	call L_542D		;5408
	ld b,(hl)			;540b
	ld hl,0404fh		;540c
	ld a,(hl)			;540f
	ld hl,05438h		;5410
	call L_542D		;5413
	ld c,(hl)			;5416
	ld hl,0408fh		;5417
	ld a,(hl)			;541a
	ld hl,0543ch		;541b
	call L_542D		;541e
	ld a,(hl)			;5421
	or b			;5422
	or c			;5423
L_5424:
	ld e,a			;5424
	ld (04243h),a		;5425
	ld a,007h		;5428
	jp L_5715		;542a
L_542D:
	and 003h		;542d
	ld e,a			;542f
	ld d,000h		;5430
	add hl,de			;5432
	ret			;5433

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5434..0x5440  (12 bytes)
DATA_5434:
	defb 089h,081h,088h,080h,092h,082h,090h,080h,0a4h,084h,0a0h,080h	; 5434  ............

; ======================================================================
; CODIGO 0x5440..0x5739  (761 bytes)
; ======================================================================


L_5440:
	ld ix,0424bh		;5440
	ld bc,04257h		;5444
	ld de,0424dh		;5447
	ld hl,040cch		;544a
	ld a,(de)			;544d
	res 0,(ix+000h)		;544e
	cp (hl)			;5452
	jp z,L_545C		;5453
	set 0,(ix+000h)		;5456
	ld a,(hl)			;545a
	ld (de),a			;545b
L_545C:
	inc de			;545c
	inc hl			;545d
	ld a,(de)			;545e
	res 1,(ix+000h)		;545f
	cp (hl)			;5463
	jp z,L_546D		;5464
	set 1,(ix+000h)		;5467
	ld a,(hl)			;546b
	ld (de),a			;546c
L_546D:
	inc de			;546d
	inc hl			;546e
	res 2,(ix+001h)		;546f
	ld a,(bc)			;5473
	cp (hl)			;5474
	jp z,L_547E		;5475
	set 2,(ix+001h)		;5478
	ld a,(hl)			;547c
	ld (bc),a			;547d
L_547E:
	inc bc			;547e
	ld hl,0410ch		;547f
	ld a,(de)			;5482
	res 2,(ix+000h)		;5483
	cp (hl)			;5487
	jp z,L_5491		;5488
	set 2,(ix+000h)		;548b
	ld a,(hl)			;548f
	ld (de),a			;5490
L_5491:
	inc de			;5491
	inc hl			;5492
	ld a,(de)			;5493
	res 3,(ix+000h)		;5494
	cp (hl)			;5498
	jp z,L_54A2		;5499
	set 3,(ix+000h)		;549c
	ld a,(hl)			;54a0
	ld (de),a			;54a1
L_54A2:
	inc de			;54a2
	inc hl			;54a3
	res 3,(ix+001h)		;54a4
	ld a,(bc)			;54a8
	cp (hl)			;54a9
	jp z,L_54B3		;54aa
	set 3,(ix+001h)		;54ad
	ld a,(hl)			;54b1
	ld (bc),a			;54b2
L_54B3:
	inc bc			;54b3
	ld hl,0414ch		;54b4
	ld a,(de)			;54b7
	res 4,(ix+000h)		;54b8
	cp (hl)			;54bc
	jp z,L_54C6		;54bd
	set 4,(ix+000h)		;54c0
	ld a,(hl)			;54c4
	ld (de),a			;54c5
L_54C6:
	inc de			;54c6
	inc hl			;54c7
	ld a,(de)			;54c8
	res 5,(ix+000h)		;54c9
	cp (hl)			;54cd
	jp z,L_54D7		;54ce
	set 5,(ix+000h)		;54d1
	ld a,(hl)			;54d5
	ld (de),a			;54d6
L_54D7:
	inc de			;54d7
	inc hl			;54d8
	res 4,(ix+001h)		;54d9
	ld a,(bc)			;54dd
	cp (hl)			;54de
	jp z,L_54E8		;54df
	set 4,(ix+001h)		;54e2
	ld a,(hl)			;54e6
	ld (bc),a			;54e7
L_54E8:
	inc bc			;54e8
	ld hl,0418ch		;54e9
	ld a,(de)			;54ec
	res 6,(ix+000h)		;54ed
	cp (hl)			;54f1
	jp z,L_54FB		;54f2
	set 6,(ix+000h)		;54f5
	ld a,(hl)			;54f9
	ld (de),a			;54fa
L_54FB:
	inc de			;54fb
	inc hl			;54fc
	ld a,(de)			;54fd
	res 7,(ix+000h)		;54fe
	cp (hl)			;5502
	jp z,L_550C		;5503
	set 7,(ix+000h)		;5506
	ld a,(hl)			;550a
	ld (de),a			;550b
L_550C:
	inc de			;550c
	inc hl			;550d
	res 5,(ix+001h)		;550e
	ld a,(bc)			;5512
	cp (hl)			;5513
	jp z,L_551D		;5514
	set 5,(ix+001h)		;5517
	ld a,(hl)			;551b
	ld (bc),a			;551c
L_551D:
	inc bc			;551d
	ld hl,041cch		;551e
	ld a,(de)			;5521
	res 0,(ix+001h)		;5522
	cp (hl)			;5526
	jp z,L_5530		;5527
	set 0,(ix+001h)		;552a
	ld a,(hl)			;552e
	ld (de),a			;552f
L_5530:
	inc de			;5530
	inc hl			;5531
	ld a,(de)			;5532
	res 1,(ix+001h)		;5533
	cp (hl)			;5537
	jp z,L_5541		;5538
	set 1,(ix+001h)		;553b
	ld a,(hl)			;553f
	ld (de),a			;5540
L_5541:
	inc de			;5541
	inc hl			;5542
	res 6,(ix+001h)		;5543
	ld a,(bc)			;5547
	cp (hl)			;5548
	jp z,L_5552		;5549
	set 6,(ix+001h)		;554c
	ld a,(hl)			;5550
	ld (bc),a			;5551
L_5552:
	inc bc			;5552
	ret			;5553
L_5554:
	ld e,000h		;5554
	ld hl,040cfh		;5556
	ld c,001h		;5559
	ld a,(hl)			;555b
	or a			;555c
	jp z,L_5561		;555d
	ld a,c			;5560
L_5561:
	or e			;5561
	ld e,a			;5562
	ld hl,0410fh		;5563
	sla c		;5566
	ld a,(hl)			;5568
	or a			;5569
	jp z,L_556E		;556a
	ld a,c			;556d
L_556E:
	or e			;556e
	ld e,a			;556f
	ld hl,0414fh		;5570
	sla c		;5573
	ld a,(hl)			;5575
	or a			;5576
	jp z,L_557B		;5577
	ld a,c			;557a
L_557B:
	or e			;557b
	ld e,a			;557c
	ld hl,0418fh		;557d
	sla c		;5580
	ld a,(hl)			;5582
	or a			;5583
	jp z,L_5588		;5584
	ld a,c			;5587
L_5588:
	or e			;5588
	ld e,a			;5589
	ld hl,041cfh		;558a
	sla c		;558d
	ld a,(hl)			;558f
	or a			;5590
	jp z,L_5595		;5591
	ld a,c			;5594
L_5595:
	or e			;5595
	ld e,a			;5596
	ld hl,0425ch		;5597
	ld a,(hl)			;559a
	cp e			;559b
	jp z,L_55A6		;559c
	ld (hl),e			;559f
	ld hl,0424ch		;55a0
	set 7,(hl)		;55a3
	ret			;55a5
L_55A6:
	ld hl,0424ch		;55a6
	res 7,(hl)		;55a9
	ret			;55ab
L_55AC:
	ld ix,0424bh		;55ac
	ld hl,0424dh		;55b0
	ld de,0b8a0h		;55b3
	bit 0,(ix+000h)		;55b6
	call nz,L_5642		;55ba
	inc hl			;55bd
	inc de			;55be
	bit 1,(ix+000h)		;55bf
	call nz,L_5642		;55c3
	inc hl			;55c6
	inc de			;55c7
	bit 2,(ix+000h)		;55c8
	call nz,L_5642		;55cc
	inc hl			;55cf
	inc de			;55d0
	bit 3,(ix+000h)		;55d1
	call nz,L_5642		;55d5
	inc hl			;55d8
	inc de			;55d9
	bit 4,(ix+000h)		;55da
	call nz,L_5642		;55de
	inc hl			;55e1
	inc de			;55e2
	bit 5,(ix+000h)		;55e3
	call nz,L_5642		;55e7
	inc hl			;55ea
	inc de			;55eb
	bit 6,(ix+000h)		;55ec
	call nz,L_5642		;55f0
	inc hl			;55f3
	inc de			;55f4
	bit 7,(ix+000h)		;55f5
	call nz,L_5642		;55f9
	inc hl			;55fc
	inc de			;55fd
	bit 0,(ix+001h)		;55fe
	call nz,L_5642		;5602
	inc hl			;5605
	inc de			;5606
	bit 1,(ix+001h)		;5607
	call nz,L_5642		;560b
	inc hl			;560e
	inc de			;560f
	bit 2,(ix+001h)		;5610
	call nz,L_5642		;5614
	inc hl			;5617
	inc de			;5618
	bit 3,(ix+001h)		;5619
	call nz,L_5642		;561d
	inc hl			;5620
	inc de			;5621
	bit 4,(ix+001h)		;5622
	call nz,L_5642		;5626
	inc hl			;5629
	inc de			;562a
	bit 5,(ix+001h)		;562b
	call nz,L_5642		;562f
	inc hl			;5632
	inc de			;5633
	bit 6,(ix+001h)		;5634
	call nz,L_5642		;5638
	inc hl			;563b
	inc de			;563c
	bit 7,(ix+001h)		;563d
	ret z			;5641
L_5642:
	call L_571F		;5642
	ld a,(hl)			;5645
	ld (de),a			;5646
	call L_572C		;5647
	ret			;564a
L_564B:
	ld ix,040c0h		;564b
	bit 7,(ix+02bh)		;564f
	jp z,L_5666		;5653
	res 7,(ix+02bh)		;5656
	ld l,(ix+01bh)		;565a
	ld h,(ix+01ch)		;565d
	ld de,0b800h		;5660
	call L_56F8		;5663
L_5666:
	ld a,(0428bh)		;5666
	res 4,a		;5669
	ld (0428bh),a		;566b
	ld ix,04100h		;566e
	bit 7,(ix+02bh)		;5672
	jp z,L_5699		;5676
	res 7,(ix+02bh)		;5679
	bit 0,a		;567d
	jp z,L_568D		;567f
	set 4,a		;5682
	ld (0428bh),a		;5684
	ld hl,04263h		;5687
	jp L_5693		;568a
L_568D:
	ld l,(ix+01bh)		;568d
	ld h,(ix+01ch)		;5690
L_5693:
	ld de,0b820h		;5693
	call L_56F8		;5696
L_5699:
	ld a,(0428bh)		;5699
	bit 3,a		;569c
	jp z,L_56AC		;569e
	bit 4,a		;56a1
	jp z,L_56C7		;56a3
	ld hl,04263h		;56a6
	jp L_56C1		;56a9
L_56AC:
	ld ix,04140h		;56ac
	bit 7,(ix+02bh)		;56b0
	jp z,L_56C7		;56b4
	res 7,(ix+02bh)		;56b7
	ld l,(ix+01bh)		;56bb
	ld h,(ix+01ch)		;56be
L_56C1:
	ld de,0b840h		;56c1
	call L_56F8		;56c4
L_56C7:
	ld ix,04180h		;56c7
	bit 7,(ix+02bh)		;56cb
	jp z,L_56E2		;56cf
	res 7,(ix+02bh)		;56d2
	ld l,(ix+01bh)		;56d6
	ld h,(ix+01ch)		;56d9
	ld de,0b860h		;56dc
	call L_56F8		;56df
L_56E2:
	ld ix,041c0h		;56e2
	bit 7,(ix+02bh)		;56e6
	ret z			;56ea
	res 7,(ix+02bh)		;56eb
	ld l,(ix+01bh)		;56ef
	ld h,(ix+01ch)		;56f2
	ld de,0b880h		;56f5
L_56F8:
	push bc			;56f8
	call L_571F		;56f9
	push bc			;56fc
	xor a			;56fd
	ld (0b8afh),a		;56fe
	ld b,020h		;5701
L_5703:
	ld a,(hl)			;5703
	ld (de),a			;5704
	inc hl			;5705
	inc de			;5706
	djnz L_5703		;5707
	ld a,(0425ch)		;5709
	ld (0b8afh),a		;570c
	pop bc			;570f
	call L_572C		;5710
	pop bc			;5713
	ret			;5714
L_5715:
	di			;5715
	out (0a0h),a		;5716
	ex af,af'			;5718
	ld a,e			;5719
	out (0a1h),a		;571a
	ex af,af'			;571c
	ei			;571d
	ret			;571e
L_571F:
	di			;571f
	ld a,020h		;5720
	ld (0bffeh),a		;5722
	ld a,080h		;5725
	ld (0b000h),a		;5727
	ei			;572a
	ret			;572b
L_572C:
	di			;572c
	ld a,003h		;572d
	ld (0b000h),a		;572f
	ld a,03fh		;5732
	ld (0bffeh),a		;5734
	ei			;5737
	ret			;5738

; ----------------------------------------------------------------------
; DATOS sin identificar  0x5739..0x6000  (2247 bytes)
DATA_5739:
	defb 069h,057h,072h,057h,08bh,057h,0a0h,057h,0b5h,057h,0cah,057h,0e3h,057h,007h,058h	; 5739  iWrW.W.W.W.W.W.X
	defb 018h,058h,041h,058h,057h,058h,075h,058h,097h,058h,0b8h,058h,0d6h,058h,0efh,058h	; 5749  .XAXWXuX.X.X.X.X
	defb 008h,059h,023h,059h,040h,059h,061h,059h,082h,059h,0a3h,059h,0c4h,059h,0e1h,059h	; 5759  .Y#Y@YaY.Y.Y.Y.Y
	defb 0e3h,001h,0e4h,000h,070h,00bh,050h,00ah,0ffh,0e3h,001h,0e4h,000h,070h,00ah,050h	; 5769  ....p.P......p.P
	defb 009h,0e2h,008h,000h,000h,0e3h,001h,010h,009h,0e2h,008h,000h,000h,0e3h,001h,000h	; 5779  ................
	defb 009h,0ffh,0e3h,001h,0e4h,003h,080h,00bh,0e3h,004h,0e4h,001h,060h,00ah,050h,00ah	; 5789  ............`.P.
	defb 040h,00ah,030h,00ah,020h,009h,0ffh,0e2h,001h,0e5h,004h,000h,070h,000h,000h,0e8h	; 5799  @.0. .......p...
	defb 0e1h,001h,0e4h,001h,007h,006h,005h,004h,003h,002h,001h,0ffh,0e2h,001h,0e5h,00ah	; 57a9  ................
	defb 000h,070h,000h,000h,0e8h,0e1h,001h,0e4h,004h,007h,006h,005h,004h,003h,002h,001h	; 57b9  .p..............
	defb 0ffh,0e2h,001h,0e5h,00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h	; 57c9  ......B.........
	defb 006h,005h,004h,003h,002h,002h,001h,001h,000h,0ffh,0e2h,001h,0e5h,00ah,000h,012h	; 57d9  ................
	defb 0c4h,000h,0e8h,0e1h,001h,0e4h,008h,009h,008h,007h,006h,005h,0e4h,00ah,0e1h,002h	; 57e9  ................
	defb 006h,005h,004h,003h,002h,001h,000h,0e1h,006h,0e4h,00bh,001h,000h,0ffh,0e2h,001h	; 57f9  ................
	defb 0a1h,080h,0e1h,001h,0e4h,004h,007h,006h,005h,004h,003h,002h,001h,000h,0ffh,0e2h	; 5809  ................
	defb 001h,0e5h,00ah,000h,060h,000h,000h,0e8h,0e1h,001h,0e4h,008h,009h,0e3h,002h,0e4h	; 5819  ....`...........
	defb 005h,070h,00eh,060h,00dh,050h,00ch,040h,00bh,030h,00ah,020h,009h,010h,008h,0e4h	; 5829  .p.`.P.@.0. ....
	defb 002h,020h,00bh,010h,00ah,000h,009h,0ffh,0e2h,002h,0e5h,009h,000h,0a0h,0a2h,080h	; 5839  . ..............
	defb 0e1h,001h,0e4h,008h,006h,0e4h,003h,005h,004h,003h,002h,001h,000h,0ffh,0e2h,001h	; 5849  ................
	defb 0e5h,008h,001h,000h,000h,001h,0e8h,064h,000h,054h,080h,045h,000h,0e2h,003h,005h	; 5859  .......d.T.E....
	defb 000h,0e2h,001h,004h,000h,004h,080h,005h,000h,006h,000h,0ffh,0e2h,001h,0e5h,008h	; 5869  ................
	defb 001h,080h,097h,000h,098h,000h,0e8h,0e2h,001h,064h,000h,054h,080h,045h,000h,0e2h	; 5879  .........d.T.E..
	defb 003h,005h,000h,0e2h,001h,004h,000h,004h,080h,005h,000h,006h,000h,0ffh,0e2h,001h	; 5889  ................
	defb 091h,0c0h,0e1h,001h,0e4h,004h,007h,006h,005h,004h,003h,0e1h,002h,0e4h,003h,004h	; 5899  ................
	defb 003h,002h,001h,0e4h,002h,002h,001h,000h,0e1h,003h,0e4h,001h,001h,000h,0ffh,0e2h	; 58a9  ................
	defb 001h,080h,046h,0e1h,001h,0e4h,001h,009h,008h,007h,006h,005h,004h,003h,002h,001h	; 58b9  ..F.............
	defb 0e1h,003h,004h,003h,002h,001h,0e1h,00ah,0e4h,000h,001h,000h,0ffh,0e2h,001h,0a1h	; 58c9  ................
	defb 02ah,091h,04ah,081h,055h,071h,060h,061h,06ah,051h,075h,041h,080h,031h,08ah,021h	; 58d9  *.J.Uq`ajQuA.1.!
	defb 095h,011h,0a0h,001h,0b0h,0ffh,0e2h,001h,0b1h,05ah,091h,080h,081h,08ah,071h,095h	; 58e9  .........Z....q.
	defb 061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h,021h,0cah,011h,0d5h,001h,0e0h,0ffh,0e2h	; 58f9  a.Q.A.1.!.......
	defb 001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h,0d5h,071h,0e0h,061h,0eah,051h,0f5h,042h	; 5909  .........q.a.Q.B
	defb 000h,032h,00ah,022h,015h,012h,020h,002h,030h,0ffh,0e2h,001h,0c1h,0e0h,0b2h,010h	; 5919  .2.".. .0.......
	defb 0a2h,01ah,092h,025h,082h,030h,072h,03ah,062h,045h,052h,050h,042h,05ah,032h,065h	; 5929  ...%.0r:bERPBZ2e
	defb 022h,070h,012h,07ah,002h,085h,0ffh,0e2h,001h,061h,0f8h,0e1h,001h,0e4h,004h,005h	; 5939  "p.z.....a......
	defb 004h,003h,002h,001h,0e1h,002h,0e4h,003h,002h,001h,000h,000h,0e4h,002h,000h,000h	; 5949  ................
	defb 000h,0e1h,003h,0e4h,001h,000h,000h,0ffh,0e2h,001h,071h,0f8h,0e1h,001h,0e4h,004h	; 5959  ..........q.....
	defb 005h,004h,003h,002h,001h,0e1h,002h,0e4h,003h,002h,001h,001h,000h,0e4h,002h,001h	; 5969  ................
	defb 000h,000h,0e1h,003h,0e4h,001h,000h,000h,0ffh,0e2h,001h,081h,0f8h,0e1h,001h,0e4h	; 5979  ................
	defb 004h,006h,005h,004h,003h,002h,0e1h,002h,0e4h,003h,003h,002h,001h,000h,0e4h,002h	; 5989  ................
	defb 001h,000h,000h,0e1h,003h,0e4h,001h,000h,000h,0ffh,0e2h,001h,091h,0f8h,0e1h,001h	; 5999  ................
	defb 0e4h,004h,007h,006h,005h,004h,003h,0e1h,002h,0e4h,003h,004h,003h,002h,001h,0e4h	; 59a9  ................
	defb 002h,002h,001h,000h,0e1h,003h,0e4h,001h,001h,000h,0ffh,0e2h,001h,070h,018h,0e1h	; 59b9  .............p..
	defb 001h,0e4h,001h,009h,008h,007h,006h,005h,004h,003h,002h,001h,0e1h,003h,004h,003h	; 59c9  ................
	defb 002h,001h,0e1h,00ah,0e4h,000h,001h,0ffh,0e3h,001h,0e4h,000h,070h,014h,050h,014h	; 59d9  ............p.P.
	defb 040h,013h,030h,016h,020h,014h,010h,015h,000h,013h,000h,016h,000h,014h,000h,015h	; 59e9  @.0. ...........
	defb 000h,013h,000h,016h,0ffh,0b2h,05ah,0d2h,05ah,0d2h,05ah,0f2h,05ah,012h,05bh,032h	; 59f9  ......Z.Z.Z.Z.[2
	defb 05bh,052h,05bh,072h,05bh,092h,05bh,0b2h,05bh,0d2h,05bh,0f2h,05bh,012h,05ch,032h	; 5a09  [R[r[.[.[.[.[.\2
	defb 05ch,052h,05ch,072h,05ch,072h,05ch,092h,05ch,0b2h,05ch,0d2h,05ch,0d2h,05ch,0f2h	; 5a19  \R\r\r\.\.\.\.\.
	defb 05ch,012h,05dh,032h,05dh,052h,05dh,052h,05dh,072h,05dh,092h,05dh,0b2h,05dh,0d2h	; 5a29  \.]2]R]R]r].].].
	defb 05dh,0f2h,05dh,012h,05eh,012h,05eh,032h,05eh,032h,05eh,032h,05eh,052h,05eh,072h	; 5a39  ].].^.^2^2^2^R^r
	defb 05eh,092h,05eh,0b2h,05eh,0d2h,05eh,0f2h,05eh,0f2h,05eh,012h,05fh,012h,05fh,012h	; 5a49  ^.^.^.^.^.^._._.
	defb 05fh,012h,05fh,012h,05fh,012h,05fh,032h,05fh,052h,05fh,072h,05fh,092h,05fh,0b2h	; 5a59  _._._._2_R_r_._.
	defb 05fh,0d2h,05fh,0f2h,05fh,012h,060h,032h,060h,052h,060h,072h,060h,092h,060h,0b2h	; 5a69  _._._.`2`R`r`.`.
	defb 060h,0d2h,060h,0f2h,060h,012h,061h,032h,061h,052h,061h,072h,061h,092h,061h,0b2h	; 5a79  `.`.`.a2aRara.a.
	defb 061h,0d2h,061h,0f2h,061h,012h,062h,032h,062h,052h,062h,072h,062h,092h,062h,0b2h	; 5a89  a.a.a.b2bRbrb.b.
	defb 062h,0d2h,062h,0f2h,062h,012h,063h,032h,063h,052h,063h,072h,063h,092h,063h,0b2h	; 5a99  b.b.b.c2cRcrc.c.
	defb 063h,0d2h,063h,0f2h,063h,012h,064h,032h,064h,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 5aa9  c.c.c.d2d.......
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,080h,080h,080h,080h,080h,080h,080h	; 5ab9  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,0f8h,0f0h,0e8h,0e0h,0d8h,0d0h	; 5ac9  ................
	defb 0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h,080h,078h,070h,068h,060h,058h,050h	; 5ad9  ..........xph`XP
	defb 048h,040h,038h,030h,028h,020h,018h,010h,008h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h	; 5ae9  H@80( ..........
	defb 090h,080h,070h,060h,050h,040h,030h,020h,010h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h	; 5af9  ..p`P@0 ........
	defb 090h,080h,070h,060h,050h,040h,030h,020h,010h,000h,04eh,062h,06dh,075h,07ah,07dh	; 5b09  ..p`P@0 ..Nbmuz}
	defb 07eh,07fh,07eh,07dh,07ah,075h,06dh,062h,04eh,000h,0b1h,09dh,092h,08ah,085h,082h	; 5b19  ~.~}zumbN.......
	defb 081h,080h,081h,082h,085h,08ah,092h,09dh,0b1h,000h,019h,031h,047h,05ah,06ah,075h	; 5b29  ...........1GZju
	defb 07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,000h,0e7h,0cfh,0b9h,0a6h,096h,08bh	; 5b39  }.}ujZG1........
	defb 083h,080h,083h,08bh,096h,0a6h,0b9h,0cfh,0e7h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h	; 5b49  ................
	defb 090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,000h,010h,020h,030h,040h,050h,060h	; 5b59  ........... 0@P`
	defb 070h,07fh,070h,060h,050h,040h,030h,020h,010h,000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h	; 5b69  p.p`P@0 ........
	defb 0e0h,000h,020h,040h,060h,07fh,060h,040h,020h,000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h	; 5b79  .. @`.`@ .......
	defb 0e0h,000h,020h,040h,060h,07fh,060h,040h,020h,000h,019h,031h,047h,05ah,06ah,075h	; 5b89  .. @`.`@ ..1GZju
	defb 07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,000h,0f0h,0e0h,0d0h,0c0h,0b0h,0a0h	; 5b99  }.}ujZG1........
	defb 090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,000h,019h,031h,047h,05ah,06ah,075h	; 5ba9  ...........1GZju
	defb 07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,000h,0e0h,0c0h,0a0h,080h,0a0h,0c0h	; 5bb9  }.}ujZG1........
	defb 0e0h,000h,020h,040h,060h,07fh,060h,040h,020h,000h,019h,031h,047h,05ah,06ah,075h	; 5bc9  .. @`.`@ ..1GZju
	defb 07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h	; 5bd9  }.}ujZG1........
	defb 0f0h,000h,010h,020h,030h,040h,050h,060h,070h,000h,019h,031h,047h,05ah,06ah,075h	; 5be9  ... 0@P`p..1GZju
	defb 07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,080h,0a0h,0c0h,0e0h,000h,020h,040h	; 5bf9  }.}ujZG1...... @
	defb 060h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,001h,02ah,040h,050h,05ch,068h,070h	; 5c09  `..... @`.*@P\hp
	defb 078h,07fh,078h,070h,068h,05ch,050h,040h,02ah,0ffh,0d6h,0c0h,0b0h,0a4h,098h,090h	; 5c19  x.xph\P@*.......
	defb 088h,081h,088h,090h,098h,0a4h,0b0h,0c0h,0d6h,000h,040h,07fh,040h,001h,0c0h,081h	; 5c29  ..........@.@...
	defb 0c0h,001h,040h,07fh,040h,001h,0c0h,001h,040h,001h,0e0h,001h,020h,001h,0f0h,001h	; 5c39  ..@.@...@... ...
	defb 010h,001h,0ffh,0ffh,0ffh,0ffh,040h,040h,040h,078h,070h,068h,060h,058h,050h,048h	; 5c49  ......@@@xph`XPH
	defb 040h,038h,030h,028h,020h,018h,010h,008h,000h,078h,070h,068h,060h,058h,050h,048h	; 5c59  @80( ....xph`XPH
	defb 040h,038h,030h,028h,020h,018h,010h,008h,000h,000h,040h,07fh,040h,001h,010h,020h	; 5c69  @80( .....@.@..
	defb 02dh,037h,044h,04eh,059h,063h,06ch,073h,078h,07ch,07fh,07ch,078h,073h,06ch,059h	; 5c79  -7DNYclsx|.|xslY
	defb 04eh,044h,037h,02dh,020h,010h,003h,002h,001h,000h,040h,07fh,040h,010h,001h,0eah	; 5c89  ND7- .....@.@...
	defb 0d6h,0c3h,0b9h,0afh,0a4h,09ch,095h,08fh,08ah,086h,083h,081h,083h,086h,08ah,08fh	; 5c99  ................
	defb 095h,09ch,0a4h,0afh,0b9h,0c3h,0d6h,0eah,0ffh,000h,040h,07fh,040h,000h,0c0h,0ffh	; 5ca9  ..........@.@...
	defb 0c0h,005h,0ebh,0d6h,0c3h,0b9h,0afh,0a4h,09ch,095h,08fh,089h,084h,081h,084h,089h	; 5cb9  ................
	defb 08fh,095h,09ch,0a4h,0afh,0b9h,0c3h,0d6h,0eah,000h,030h,050h,060h,070h,060h,050h	; 5cc9  ..........0P`p`P
	defb 030h,000h,0d0h,0b0h,0a0h,090h,0a0h,0b0h,0d0h,000h,040h,060h,070h,060h,040h,000h	; 5cd9  0.........@`p`@.
	defb 0c0h,0a0h,090h,0a0h,0c0h,000h,070h,000h,090h,030h,050h,050h,030h,000h,000h,010h	; 5ce9  ......p..0PP0...
	defb 040h,060h,070h,060h,030h,0f0h,0e0h,0e0h,000h,020h,020h,010h,0c0h,0a0h,090h,0a0h	; 5cf9  @`p`0....  .....
	defb 0c0h,000h,000h,0d0h,0b0h,0b0h,0d0h,000h,000h,0a0h,090h,090h,0a0h,0a0h,0b0h,0b0h	; 5d09  ................
	defb 0b0h,0c0h,0c0h,0d0h,0d0h,0e0h,0e0h,0f0h,0f0h,000h,000h,010h,010h,020h,020h,030h	; 5d19  .............  0
	defb 030h,040h,040h,050h,050h,060h,060h,060h,050h,000h,07fh,000h,080h,0a0h,0c0h,0d8h	; 5d29  0@@PP```P.......
	defb 0f0h,008h,020h,030h,040h,050h,060h,070h,078h,07ch,07fh,07ch,078h,070h,060h,050h	; 5d39  .. 0@P`px|.|xp`P
	defb 040h,030h,020h,008h,0f0h,0d8h,0c0h,0a0h,080h,07fh,080h,07fh,080h,07fh,080h,07fh	; 5d49  @0 .............
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d59  ................
	defb 000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h	; 5d69  ................
	defb 000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h,000h,000h,000h	; 5d79  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5d89  ................
	defb 000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh	; 5d99  ................
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,080h,08eh,0a0h,0c0h,0e0h,000h,020h	; 5da9  ...............
	defb 03fh,03eh,03ch,03ah,037h,031h,029h,020h,01ch,010h,000h,0e6h,0c0h,0d0h,000h,020h	; 5db9  ?><:71) .......
	defb 03fh,010h,0e0h,080h,0c0h,000h,020h,000h,090h,000h,070h,050h,020h,050h,070h,030h	; 5dc9  ?..... ...pP Pp0
	defb 000h,050h,07fh,060h,010h,030h,040h,000h,0b0h,010h,060h,000h,0e0h,0f0h,000h,0b0h	; 5dd9  .P.`.0@...`.....
	defb 090h,0c0h,010h,0e0h,0a0h,0c0h,0f0h,0c0h,0a0h,080h,088h,090h,098h,0a0h,0b0h,0b0h	; 5de9  ................
	defb 0b8h,0c0h,0c8h,0d0h,0d8h,0e0h,0e8h,0f0h,0f8h,000h,008h,010h,018h,020h,028h,030h	; 5df9  ............. (0
	defb 038h,040h,048h,050h,058h,060h,068h,070h,078h,000h,000h,000h,000h,000h,078h,078h	; 5e09  8@HPX`hpx.....xx
	defb 000h,000h,080h,080h,080h,000h,000h,000h,000h,078h,078h,078h,000h,080h,080h,000h	; 5e19  .........xxx....
	defb 000h,000h,000h,078h,078h,000h,000h,080h,080h,080h,0b0h,0c0h,010h,01ah,02ah,02ch	; 5e29  ...xx.........*,
	defb 01ah,000h,0e0h,0d0h,0e0h,022h,053h,070h,075h,070h,031h,0eah,080h,088h,08ah,08ch	; 5e39  ....."Spup1.....
	defb 08eh,000h,07fh,075h,073h,062h,000h,0c0h,090h,000h,020h,030h,040h,050h,058h,060h	; 5e49  ...usb.... 0@PX`
	defb 068h,070h,068h,060h,058h,050h,040h,030h,020h,000h,0e0h,0d0h,0c0h,0b0h,0a0h,098h	; 5e59  hph`XP@0 .......
	defb 090h,088h,090h,098h,0a0h,0b0h,0c0h,0d0h,0e0h,000h,000h,000h,000h,000h,070h,070h	; 5e69  ..............pp
	defb 000h,000h,080h,080h,080h,000h,000h,000h,000h,070h,070h,070h,000h,080h,080h,000h	; 5e79  .........ppp....
	defb 000h,000h,000h,070h,070h,000h,000h,080h,080h,000h,000h,000h,080h,000h,070h,070h	; 5e89  ...pp.........pp
	defb 070h,000h,000h,000h,080h,000h,000h,000h,080h,080h,080h,080h,000h,080h,000h,000h	; 5e99  p...............
	defb 000h,000h,080h,080h,080h,000h,080h,080h,080h,000h,030h,0f0h,030h,040h,050h,060h	; 5ea9  ..........0.0@P`
	defb 060h,070h,079h,070h,078h,040h,000h,000h,00eh,070h,083h,060h,050h,000h,000h,000h	; 5eb9  `pypx@...p.`P...
	defb 026h,074h,082h,084h,065h,064h,0e4h,093h,084h,070h,070h,070h,070h,070h,070h,070h	; 5ec9  &t..ed...ppppppp
	defb 070h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,080h,080h,080h,070h	; 5ed9  p........ppp...p
	defb 070h,070h,070h,080h,080h,080h,080h,080h,080h,070h,070h,060h,080h,090h,090h,080h	; 5ee9  ppp......pp`....
	defb 080h,040h,040h,030h,080h,090h,090h,080h,080h,020h,020h,010h,080h,090h,090h,080h	; 5ef9  .@@0.....  .....
	defb 080h,000h,000h,0f0h,080h,090h,090h,080h,080h,000h,00ah,015h,020h,02ah,035h,040h	; 5f09  ............ *5@
	defb 04ah,055h,060h,06ah,075h,07fh,060h,040h,020h,000h,0e0h,0c0h,0a0h,080h,08ah,095h	; 5f19  JU`ju.`@ .......
	defb 0a0h,0aah,0b5h,0c0h,0cah,0d5h,0e0h,0eah,0f5h,080h,080h,080h,080h,080h,080h,080h	; 5f29  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 5f39  ................
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 5f49  ................
	defb 07fh,080h,080h,080h,080h,080h,080h,080h,080h,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 5f59  ................
	defb 07fh,080h,080h,080h,080h,080h,080h,080h,080h,000h,07fh,000h,080h,0a0h,0c0h,0d8h	; 5f69  ................
	defb 0f0h,008h,020h,030h,040h,050h,060h,070h,078h,07ch,07fh,07ch,078h,070h,060h,050h	; 5f79  .. 0@P`px|.|xp`P
	defb 040h,030h,020h,008h,0f0h,0d8h,0c0h,0a0h,080h,000h,07fh,070h,070h,060h,060h,040h	; 5f89  @0 ........pp``@
	defb 020h,000h,0e0h,0c0h,0a0h,0a0h,090h,090h,080h,000h,07fh,070h,070h,060h,060h,040h	; 5f99   ..........pp``@
	defb 020h,000h,0e0h,0c0h,0a0h,0a0h,090h,090h,000h,080h,07fh,080h,070h,080h,060h,080h	; 5fa9   ...........p.`.
	defb 050h,080h,040h,080h,030h,080h,020h,080h,010h,080h,000h,080h,0f0h,080h,0e0h,080h	; 5fb9  P.@.0. .........
	defb 0d0h,080h,0c0h,080h,0b0h,080h,0a0h,080h,090h,080h,07fh,080h,07fh,080h,07fh,080h	; 5fc9  ................
	defb 07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,060h,080h,040h,080h	; 5fd9  ............`.@.
	defb 010h,080h,0f0h,080h,0d0h,080h,0b0h,080h,090h,000h,080h,020h,080h,040h,080h,060h	; 5fe9  ........... .@.`
	defb 080h,07fh,080h,060h,080h,040h,080h	; 5ff9
