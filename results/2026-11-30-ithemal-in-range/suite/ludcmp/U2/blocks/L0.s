vmovupd	%ymm1, -224(%r14,%rcx,8)
vmovupd	%ymm1, -192(%r14,%rcx,8)
vmovupd	%ymm1, -160(%r14,%rcx,8)
vmovupd	%ymm1, -128(%r14,%rcx,8)
vmovupd	%ymm1, -224(%rax,%rcx,8)
vmovupd	%ymm1, -192(%rax,%rcx,8)
vmovupd	%ymm1, -160(%rax,%rcx,8)
vmovupd	%ymm1, -128(%rax,%rcx,8)
vpmovqd	%ymm0, %xmm14
vpsubd	%xmm2, %xmm14, %xmm15
vpaddd	%xmm3, %xmm14, %xmm16
vpaddd	%xmm4, %xmm14, %xmm17
vcvtdq2pd	%xmm15, %ymm15
vcvtdq2pd	%xmm16, %ymm16
vcvtdq2pd	%xmm17, %ymm17
vpaddd	%xmm5, %xmm14, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm6, %ymm15, %ymm15
vdivpd	%ymm6, %ymm16, %ymm16
vdivpd	%ymm6, %ymm17, %ymm17
vdivpd	%ymm6, %ymm18, %ymm18
vmulpd	%ymm7, %ymm15, %ymm15
vmulpd	%ymm7, %ymm16, %ymm16
vmulpd	%ymm7, %ymm17, %ymm17
vmulpd	%ymm7, %ymm18, %ymm18
vaddpd	%ymm8, %ymm15, %ymm15
vaddpd	%ymm8, %ymm16, %ymm16
vaddpd	%ymm8, %ymm17, %ymm17
vmovupd	%ymm15, -224(%rbx,%rcx,8)
vmovupd	%ymm16, -192(%rbx,%rcx,8)
vaddpd	%ymm8, %ymm18, %ymm15
vmovupd	%ymm17, -160(%rbx,%rcx,8)
vmovupd	%ymm15, -128(%rbx,%rcx,8)
cmpq	$2012, %rcx
je	LBB0_6
vmovupd	%ymm1, -96(%r14,%rcx,8)
vmovupd	%ymm1, -64(%r14,%rcx,8)
vmovupd	%ymm1, -32(%r14,%rcx,8)
vmovupd	%ymm1, (%r14,%rcx,8)
vmovupd	%ymm1, -96(%rax,%rcx,8)
vmovupd	%ymm1, -64(%rax,%rcx,8)
vmovupd	%ymm1, -32(%rax,%rcx,8)
vmovupd	%ymm1, (%rax,%rcx,8)
vpaddd	%xmm9, %xmm14, %xmm15
vpaddd	%xmm10, %xmm14, %xmm16
vpaddd	%xmm11, %xmm14, %xmm17
vpaddd	%xmm12, %xmm14, %xmm14
vcvtdq2pd	%xmm15, %ymm15
vcvtdq2pd	%xmm16, %ymm16
vcvtdq2pd	%xmm17, %ymm17
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vdivpd	%ymm6, %ymm16, %ymm16
vdivpd	%ymm6, %ymm17, %ymm17
vdivpd	%ymm6, %ymm14, %ymm14
vmulpd	%ymm7, %ymm15, %ymm15
vmulpd	%ymm7, %ymm16, %ymm16
vmulpd	%ymm7, %ymm17, %ymm17
vmulpd	%ymm7, %ymm14, %ymm14
vaddpd	%ymm8, %ymm15, %ymm15
vaddpd	%ymm8, %ymm16, %ymm16
vaddpd	%ymm8, %ymm17, %ymm17
vaddpd	%ymm8, %ymm14, %ymm14
vmovupd	%ymm15, -96(%rbx,%rcx,8)
vmovupd	%ymm16, -64(%rbx,%rcx,8)
vmovupd	%ymm17, -32(%rbx,%rcx,8)
vmovupd	%ymm14, (%rbx,%rcx,8)
vpaddq	%ymm0, %ymm13, %ymm0
addq	$32, %rcx
jmp	LBB0_2
