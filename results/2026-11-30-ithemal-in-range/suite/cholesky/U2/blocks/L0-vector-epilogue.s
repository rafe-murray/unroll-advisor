vpsubd	%xmm0, %xmm7, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm8, %ymm1, %ymm1
vaddpd	%ymm1, %ymm9, %ymm1
vmovupd	%ymm1, (%rbx,%rcx,8)
addq	$4, %rcx
vpaddd	%xmm0, %xmm10, %xmm0
cmpq	%rcx, %rdx
jne	LBB0_14
