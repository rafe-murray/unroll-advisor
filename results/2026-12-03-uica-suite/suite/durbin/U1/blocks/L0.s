vpsubd	%xmm0, %xmm1, %xmm6
vpsubd	%xmm0, %xmm2, %xmm7
vpsubd	%xmm0, %xmm3, %xmm8
vpsubd	%xmm0, %xmm4, %xmm9
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vmovups	%ymm6, -96(%r15,%rax,8)
vmovups	%ymm7, -64(%r15,%rax,8)
vmovups	%ymm8, -32(%r15,%rax,8)
vmovups	%ymm9, (%r15,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm0
addq	$16, %rax
cmpq	$2012, %rax
jne	LBB0_1
