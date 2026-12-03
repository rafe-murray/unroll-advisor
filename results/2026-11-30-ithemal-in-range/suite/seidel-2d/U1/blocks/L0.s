vpaddd	%xmm1, %xmm9, %xmm10
vpaddd	%xmm2, %xmm9, %xmm11
vpaddd	%xmm3, %xmm9, %xmm12
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vpaddd	%xmm4, %xmm9, %xmm13
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vfmadd213pd	%ymm5, %ymm8, %ymm10
vfmadd213pd	%ymm5, %ymm8, %ymm11
vfmadd213pd	%ymm5, %ymm8, %ymm12
vfmadd213pd	%ymm5, %ymm8, %ymm13
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm10, -96(%rax,%rdx,8)
vmovupd	%ymm11, -64(%rax,%rdx,8)
vmovupd	%ymm12, -32(%rax,%rdx,8)
vdivpd	%ymm6, %ymm13, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$16, %rdx
vpaddd	%xmm7, %xmm9, %xmm9
cmpq	$2000, %rdx
jne	LBB0_2
