vpsubd	%xmm0, %xmm1, %xmm10
vpsubd	%xmm0, %xmm2, %xmm11
vpsubd	%xmm0, %xmm3, %xmm12
vpsubd	%xmm0, %xmm4, %xmm13
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vmovups	%ymm10, -224(%r15,%rax,8)
vmovups	%ymm11, -192(%r15,%rax,8)
vmovups	%ymm12, -160(%r15,%rax,8)
vmovups	%ymm13, -128(%r15,%rax,8)
cmpq	$2012, %rax
je	LBB0_3
vpsubd	%xmm0, %xmm5, %xmm10
vpsubd	%xmm0, %xmm6, %xmm11
vpsubd	%xmm0, %xmm7, %xmm12
vpsubd	%xmm0, %xmm8, %xmm13
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vmovups	%ymm10, -96(%r15,%rax,8)
vmovups	%ymm11, -64(%r15,%rax,8)
vmovups	%ymm12, -32(%r15,%rax,8)
vmovups	%ymm13, (%r15,%rax,8)
vpaddd	%xmm0, %xmm9, %xmm0
addq	$32, %rax
jmp	LBB0_1
