vpaddd	LCPI0_1(%rip){1to4}, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -480(%rbx,%rax,8)
vpaddd	LCPI0_3(%rip){1to4}, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -480(%r14,%rax,8)
vpaddd	LCPI0_4(%rip){1to4}, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -448(%rbx,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -448(%r14,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -416(%rbx,%rax,8)
vpaddd	%xmm7, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -416(%r14,%rax,8)
vpaddd	%xmm0, %xmm8, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -384(%rbx,%rax,8)
vpaddd	%xmm0, %xmm9, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -384(%r14,%rax,8)
cmpq	$2044, %rax
je	LBB0_6
vpaddd	LCPI0_10(%rip){1to4}, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -352(%rbx,%rax,8)
vpaddd	%xmm0, %xmm11, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -352(%r14,%rax,8)
vpaddd	%xmm0, %xmm12, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -320(%rbx,%rax,8)
vpaddd	%xmm0, %xmm13, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -320(%r14,%rax,8)
vpaddd	%xmm0, %xmm14, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -288(%rbx,%rax,8)
vpaddd	%xmm0, %xmm15, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -288(%r14,%rax,8)
vpaddd	%xmm16, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -256(%rbx,%rax,8)
vpaddd	%xmm17, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -256(%r14,%rax,8)
vpaddd	%xmm18, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -224(%rbx,%rax,8)
vpaddd	%xmm19, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -224(%r14,%rax,8)
vpaddd	%xmm20, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -192(%rbx,%rax,8)
vpaddd	%xmm21, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -192(%r14,%rax,8)
vpaddd	%xmm22, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -160(%rbx,%rax,8)
vpaddd	%xmm23, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -160(%r14,%rax,8)
vpaddd	%xmm24, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -128(%rbx,%rax,8)
vpaddd	%xmm25, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -128(%r14,%rax,8)
vpaddd	%xmm26, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -96(%rbx,%rax,8)
vpaddd	%xmm27, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -96(%r14,%rax,8)
vpaddd	%xmm28, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -64(%rbx,%rax,8)
vpaddd	%xmm29, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -64(%r14,%rax,8)
vpaddd	%xmm30, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -32(%rbx,%rax,8)
vpaddd	%xmm31, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, -32(%r14,%rax,8)
vpaddd	%xmm1, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, (%rbx,%rax,8)
vpaddd	%xmm3, %xmm0, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm2, %ymm4, %ymm4
vmovupd	%ymm4, (%r14,%rax,8)
vpaddd	%xmm0, %xmm10, %xmm0
addq	$64, %rax
jmp	LBB0_2
