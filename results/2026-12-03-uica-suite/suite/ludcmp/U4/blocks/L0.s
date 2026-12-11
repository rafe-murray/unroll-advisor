vmovupd	%ymm1, -480(%r14,%rax,8)
vmovupd	%ymm1, -448(%r14,%rax,8)
vmovupd	%ymm1, -416(%r14,%rax,8)
vmovupd	%ymm1, -384(%r14,%rax,8)
vmovupd	%ymm1, -480(%r12,%rax,8)
vmovupd	%ymm1, -448(%r12,%rax,8)
vmovupd	%ymm1, -416(%r12,%rax,8)
vmovupd	%ymm1, -384(%r12,%rax,8)
vpmovqd	%ymm0, %xmm22
vpsubd	%xmm2, %xmm22, %xmm23
vpaddd	%xmm3, %xmm22, %xmm24
vpaddd	%xmm4, %xmm22, %xmm25
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vpaddd	%xmm5, %xmm22, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vdivpd	%ymm6, %ymm25, %ymm25
vdivpd	%ymm6, %ymm26, %ymm26
vmulpd	%ymm7, %ymm23, %ymm23
vmulpd	%ymm7, %ymm24, %ymm24
vmulpd	%ymm7, %ymm25, %ymm25
vmulpd	%ymm7, %ymm26, %ymm26
vaddpd	%ymm8, %ymm23, %ymm23
vaddpd	%ymm8, %ymm24, %ymm24
vaddpd	%ymm8, %ymm25, %ymm25
vmovupd	%ymm23, -480(%rbx,%rax,8)
vmovupd	%ymm24, -448(%rbx,%rax,8)
vaddpd	%ymm8, %ymm26, %ymm23
vmovupd	%ymm25, -416(%rbx,%rax,8)
vmovupd	%ymm23, -384(%rbx,%rax,8)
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
vpaddd	%xmm9, %xmm22, %xmm23
vpaddd	%xmm10, %xmm22, %xmm24
vpaddd	%xmm11, %xmm22, %xmm25
vpaddd	%xmm12, %xmm22, %xmm26
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vcvtdq2pd	%xmm26, %ymm26
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vdivpd	%ymm6, %ymm25, %ymm25
vdivpd	%ymm6, %ymm26, %ymm26
vmulpd	%ymm7, %ymm23, %ymm23
vmulpd	%ymm7, %ymm24, %ymm24
vmulpd	%ymm7, %ymm25, %ymm25
vmulpd	%ymm7, %ymm26, %ymm26
vaddpd	%ymm8, %ymm23, %ymm23
vaddpd	%ymm8, %ymm24, %ymm24
vaddpd	%ymm8, %ymm25, %ymm25
vaddpd	%ymm8, %ymm26, %ymm26
vmovupd	%ymm23, -352(%rbx,%rax,8)
vmovupd	%ymm24, -320(%rbx,%rax,8)
vmovupd	%ymm25, -288(%rbx,%rax,8)
vmovupd	%ymm26, -256(%rbx,%rax,8)
vmovupd	%ymm1, -224(%r14,%rax,8)
vmovupd	%ymm1, -192(%r14,%rax,8)
vmovupd	%ymm1, -160(%r14,%rax,8)
vmovupd	%ymm1, -128(%r14,%rax,8)
vmovupd	%ymm1, -224(%r12,%rax,8)
vmovupd	%ymm1, -192(%r12,%rax,8)
vmovupd	%ymm1, -160(%r12,%rax,8)
vmovupd	%ymm1, -128(%r12,%rax,8)
vpaddd	%xmm13, %xmm22, %xmm23
vpaddd	%xmm14, %xmm22, %xmm24
vpaddd	%xmm15, %xmm22, %xmm25
vpaddd	%xmm16, %xmm22, %xmm26
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vcvtdq2pd	%xmm26, %ymm26
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vdivpd	%ymm6, %ymm25, %ymm25
vdivpd	%ymm6, %ymm26, %ymm26
vmulpd	%ymm7, %ymm23, %ymm23
vmulpd	%ymm7, %ymm24, %ymm24
vmulpd	%ymm7, %ymm25, %ymm25
vmulpd	%ymm7, %ymm26, %ymm26
vaddpd	%ymm8, %ymm23, %ymm23
vaddpd	%ymm8, %ymm24, %ymm24
vaddpd	%ymm8, %ymm25, %ymm25
vaddpd	%ymm8, %ymm26, %ymm26
vmovupd	%ymm23, -224(%rbx,%rax,8)
vmovupd	%ymm24, -192(%rbx,%rax,8)
vmovupd	%ymm25, -160(%rbx,%rax,8)
vmovupd	%ymm26, -128(%rbx,%rax,8)
vmovupd	%ymm1, -96(%r14,%rax,8)
vmovupd	%ymm1, -64(%r14,%rax,8)
vmovupd	%ymm1, -32(%r14,%rax,8)
vmovupd	%ymm1, (%r14,%rax,8)
vmovupd	%ymm1, -96(%r12,%rax,8)
vmovupd	%ymm1, -64(%r12,%rax,8)
vmovupd	%ymm1, -32(%r12,%rax,8)
vmovupd	%ymm1, (%r12,%rax,8)
vpaddd	%xmm17, %xmm22, %xmm23
vpaddd	%xmm18, %xmm22, %xmm24
vpaddd	%xmm19, %xmm22, %xmm25
vpaddd	%xmm20, %xmm22, %xmm22
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vdivpd	%ymm6, %ymm25, %ymm25
vdivpd	%ymm6, %ymm22, %ymm22
vmulpd	%ymm7, %ymm23, %ymm23
vmulpd	%ymm7, %ymm24, %ymm24
vmulpd	%ymm7, %ymm25, %ymm25
vmulpd	%ymm7, %ymm22, %ymm22
vaddpd	%ymm8, %ymm23, %ymm23
vaddpd	%ymm8, %ymm24, %ymm24
vaddpd	%ymm8, %ymm25, %ymm25
vaddpd	%ymm8, %ymm22, %ymm22
vmovupd	%ymm23, -96(%rbx,%rax,8)
vmovupd	%ymm24, -64(%rbx,%rax,8)
vmovupd	%ymm25, -32(%rbx,%rax,8)
vmovupd	%ymm22, (%rbx,%rax,8)
vpaddq	%ymm21, %ymm0, %ymm0
addq	$64, %rax
jmp	LBB0_2
