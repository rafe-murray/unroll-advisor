vmovupd	%ymm1, -992(%r14,%rax,8)
vmovupd	%ymm1, -960(%r14,%rax,8)
vmovupd	%ymm1, -928(%r14,%rax,8)
vmovupd	%ymm1, -896(%r14,%rax,8)
vmovupd	%ymm1, -992(%r12,%rax,8)
vmovupd	%ymm1, -960(%r12,%rax,8)
vmovupd	%ymm1, -928(%r12,%rax,8)
vmovupd	%ymm1, -896(%r12,%rax,8)
vpmovqd	%ymm0, %xmm11
vpcmpeqd	%xmm12, %xmm12, %xmm12
vpsubd	%xmm12, %xmm11, %xmm12
vpaddd	LCPI0_1(%rip){1to4}, %xmm11, %xmm13
vpaddd	LCPI0_2(%rip){1to4}, %xmm11, %xmm14
vpaddd	LCPI0_3(%rip){1to4}, %xmm11, %xmm15
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vaddpd	%ymm8, %ymm15, %ymm15
vmovupd	%ymm12, -992(%rbx,%rax,8)
vmovupd	%ymm13, -960(%rbx,%rax,8)
vmovupd	%ymm14, -928(%rbx,%rax,8)
vmovupd	%ymm15, -896(%rbx,%rax,8)
vmovupd	%ymm1, -864(%r14,%rax,8)
vmovupd	%ymm1, -832(%r14,%rax,8)
vmovupd	%ymm1, -800(%r14,%rax,8)
vmovupd	%ymm1, -768(%r14,%rax,8)
vmovupd	%ymm1, -864(%r12,%rax,8)
vmovupd	%ymm1, -832(%r12,%rax,8)
vmovupd	%ymm1, -800(%r12,%rax,8)
vmovupd	%ymm1, -768(%r12,%rax,8)
vpaddd	LCPI0_7(%rip){1to4}, %xmm11, %xmm12
vpaddd	LCPI0_8(%rip){1to4}, %xmm11, %xmm13
vpaddd	LCPI0_9(%rip){1to4}, %xmm11, %xmm14
vpaddd	LCPI0_10(%rip){1to4}, %xmm11, %xmm15
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vaddpd	%ymm8, %ymm15, %ymm15
vmovupd	%ymm12, -864(%rbx,%rax,8)
vmovupd	%ymm13, -832(%rbx,%rax,8)
vmovupd	%ymm14, -800(%rbx,%rax,8)
vmovupd	%ymm15, -768(%rbx,%rax,8)
vmovupd	%ymm1, -736(%r14,%rax,8)
vmovupd	%ymm1, -704(%r14,%rax,8)
vmovupd	%ymm1, -672(%r14,%rax,8)
vmovupd	%ymm1, -640(%r14,%rax,8)
vmovupd	%ymm1, -736(%r12,%rax,8)
vmovupd	%ymm1, -704(%r12,%rax,8)
vmovupd	%ymm1, -672(%r12,%rax,8)
vmovupd	%ymm1, -640(%r12,%rax,8)
vpaddd	LCPI0_11(%rip){1to4}, %xmm11, %xmm12
vpaddd	LCPI0_12(%rip){1to4}, %xmm11, %xmm13
vpaddd	LCPI0_13(%rip){1to4}, %xmm11, %xmm14
vpaddd	%xmm16, %xmm11, %xmm15
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vaddpd	%ymm8, %ymm15, %ymm15
vmovupd	%ymm12, -736(%rbx,%rax,8)
vmovupd	%ymm13, -704(%rbx,%rax,8)
vmovupd	%ymm14, -672(%rbx,%rax,8)
vmovupd	%ymm15, -640(%rbx,%rax,8)
vmovupd	%ymm1, -608(%r14,%rax,8)
vmovupd	%ymm1, -576(%r14,%rax,8)
vmovupd	%ymm1, -544(%r14,%rax,8)
vmovupd	%ymm1, -512(%r14,%rax,8)
vmovupd	%ymm1, -608(%r12,%rax,8)
vmovupd	%ymm1, -576(%r12,%rax,8)
vmovupd	%ymm1, -544(%r12,%rax,8)
vmovupd	%ymm1, -512(%r12,%rax,8)
vpaddd	%xmm17, %xmm11, %xmm12
vpaddd	%xmm18, %xmm11, %xmm13
vpaddd	%xmm19, %xmm11, %xmm14
vpaddd	%xmm20, %xmm11, %xmm15
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vaddpd	%ymm8, %ymm15, %ymm15
vmovupd	%ymm12, -608(%rbx,%rax,8)
vmovupd	%ymm13, -576(%rbx,%rax,8)
vmovupd	%ymm14, -544(%rbx,%rax,8)
vmovupd	%ymm15, -512(%rbx,%rax,8)
vmovupd	%ymm1, -480(%r14,%rax,8)
vmovupd	%ymm1, -448(%r14,%rax,8)
vmovupd	%ymm1, -416(%r14,%rax,8)
vmovupd	%ymm1, -384(%r14,%rax,8)
vmovupd	%ymm1, -480(%r12,%rax,8)
vmovupd	%ymm1, -448(%r12,%rax,8)
vmovupd	%ymm1, -416(%r12,%rax,8)
vmovupd	%ymm1, -384(%r12,%rax,8)
vpaddd	%xmm21, %xmm11, %xmm12
vpaddd	%xmm22, %xmm11, %xmm13
vpaddd	%xmm23, %xmm11, %xmm14
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vpaddd	%xmm24, %xmm11, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vmovupd	%ymm12, -480(%rbx,%rax,8)
vmovupd	%ymm13, -448(%rbx,%rax,8)
vaddpd	%ymm8, %ymm15, %ymm12
vmovupd	%ymm14, -416(%rbx,%rax,8)
vmovupd	%ymm12, -384(%rbx,%rax,8)
cmpq	$2044, %rax
je	LBB0_6
vmovupd	%ymm1, -352(%r14,%rax,8)
vmovupd	%ymm1, -320(%r14,%rax,8)
vmovupd	%ymm1, -288(%r14,%rax,8)
vmovupd	%ymm1, -256(%r14,%rax,8)
vmovupd	%ymm1, -352(%r12,%rax,8)
vmovupd	%ymm1, -320(%r12,%rax,8)
vmovupd	%ymm1, -288(%r12,%rax,8)
vmovupd	%ymm1, -256(%r12,%rax,8)
vpaddd	%xmm25, %xmm11, %xmm12
vpaddd	%xmm26, %xmm11, %xmm13
vpaddd	%xmm27, %xmm11, %xmm14
vpaddd	%xmm28, %xmm11, %xmm15
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vaddpd	%ymm8, %ymm15, %ymm15
vmovupd	%ymm12, -352(%rbx,%rax,8)
vmovupd	%ymm13, -320(%rbx,%rax,8)
vmovupd	%ymm14, -288(%rbx,%rax,8)
vmovupd	%ymm15, -256(%rbx,%rax,8)
vmovupd	%ymm1, -224(%r14,%rax,8)
vmovupd	%ymm1, -192(%r14,%rax,8)
vmovupd	%ymm1, -160(%r14,%rax,8)
vmovupd	%ymm1, -128(%r14,%rax,8)
vmovupd	%ymm1, -224(%r12,%rax,8)
vmovupd	%ymm1, -192(%r12,%rax,8)
vmovupd	%ymm1, -160(%r12,%rax,8)
vmovupd	%ymm1, -128(%r12,%rax,8)
vpaddd	%xmm29, %xmm11, %xmm12
vpaddd	%xmm30, %xmm11, %xmm13
vpaddd	%xmm31, %xmm11, %xmm14
vpaddd	%xmm2, %xmm11, %xmm15
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vaddpd	%ymm8, %ymm15, %ymm15
vmovupd	%ymm12, -224(%rbx,%rax,8)
vmovupd	%ymm13, -192(%rbx,%rax,8)
vmovupd	%ymm14, -160(%rbx,%rax,8)
vmovupd	%ymm15, -128(%rbx,%rax,8)
vmovupd	%ymm1, -96(%r14,%rax,8)
vmovupd	%ymm1, -64(%r14,%rax,8)
vmovupd	%ymm1, -32(%r14,%rax,8)
vmovupd	%ymm1, (%r14,%rax,8)
vmovupd	%ymm1, -96(%r12,%rax,8)
vmovupd	%ymm1, -64(%r12,%rax,8)
vmovupd	%ymm1, -32(%r12,%rax,8)
vmovupd	%ymm1, (%r12,%rax,8)
vpaddd	%xmm3, %xmm11, %xmm12
vpaddd	%xmm4, %xmm11, %xmm13
vpaddd	%xmm5, %xmm11, %xmm14
vpaddd	%xmm9, %xmm11, %xmm11
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm11, %ymm11
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm14, %ymm14
vmulpd	%ymm7, %ymm11, %ymm11
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vaddpd	%ymm8, %ymm14, %ymm14
vaddpd	%ymm8, %ymm11, %ymm11
vmovupd	%ymm12, -96(%rbx,%rax,8)
vmovupd	%ymm13, -64(%rbx,%rax,8)
vmovupd	%ymm14, -32(%rbx,%rax,8)
vmovupd	%ymm11, (%rbx,%rax,8)
vpaddq	%ymm0, %ymm10, %ymm0
subq	$-128, %rax
jmp	LBB0_2
