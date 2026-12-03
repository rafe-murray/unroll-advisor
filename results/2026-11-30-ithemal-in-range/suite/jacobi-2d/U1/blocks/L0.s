vpaddd	%xmm4, %xmm11, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vfmadd213pd	%ymm5, %ymm10, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, (%r15,%rdi,8)
vpaddd	%xmm7, %xmm11, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vfmadd213pd	%ymm8, %ymm10, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, (%rsi,%rdi,8)
addq	$4, %rdi
vpaddd	%xmm9, %xmm11, %xmm11
cmpq	$1300, %rdi
jne	LBB0_5
