vpaddd	%xmm1, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -224(%rbx,%rax,8)
vpaddd	%xmm3, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -224(%r15,%rax,8)
vpaddd	%xmm4, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -192(%rbx,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -192(%r15,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -160(%rbx,%rax,8)
vpaddd	%xmm7, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -160(%r15,%rax,8)
vpaddd	%xmm8, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -128(%rbx,%rax,8)
vpaddd	%xmm9, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -128(%r15,%rax,8)
cmpq	$2012, %rax
je	LBB0_6
vpaddd	%xmm10, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -96(%rbx,%rax,8)
vpaddd	%xmm11, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -96(%r15,%rax,8)
vpaddd	%xmm12, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -64(%rbx,%rax,8)
vpaddd	%xmm13, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -64(%r15,%rax,8)
vpaddd	%xmm14, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -32(%rbx,%rax,8)
vpaddd	%xmm15, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, -32(%r15,%rax,8)
vpaddd	%xmm16, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, (%rbx,%rax,8)
vpaddd	%xmm17, %xmm0, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm2, %ymm19, %ymm19
vmovupd	%ymm19, (%r15,%rax,8)
vpaddd	%xmm18, %xmm0, %xmm0
addq	$32, %rax
jmp	LBB0_2
