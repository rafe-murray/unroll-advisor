vpaddd	%xmm1, %xmm13, %xmm14
vpaddd	%xmm2, %xmm13, %xmm15
vpaddd	%xmm3, %xmm13, %xmm16
vpaddd	%xmm4, %xmm13, %xmm17
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vcvtdq2pd	%xmm16, %ymm16
vcvtdq2pd	%xmm17, %ymm17
vfmadd213pd	%ymm5, %ymm12, %ymm14
vfmadd213pd	%ymm5, %ymm12, %ymm15
vfmadd213pd	%ymm5, %ymm12, %ymm16
vfmadd213pd	%ymm5, %ymm12, %ymm17
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm14, -224(%rax,%rdx,8)
vmovupd	%ymm15, -192(%rax,%rdx,8)
vdivpd	%ymm6, %ymm17, %ymm14
vmovupd	%ymm16, -160(%rax,%rdx,8)
vmovupd	%ymm14, -128(%rax,%rdx,8)
cmpq	$1984, %rdx
je	LBB0_4
vpaddd	%xmm7, %xmm13, %xmm14
vpaddd	%xmm8, %xmm13, %xmm15
vpaddd	%xmm9, %xmm13, %xmm16
vpaddd	%xmm10, %xmm13, %xmm17
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vcvtdq2pd	%xmm16, %ymm16
vcvtdq2pd	%xmm17, %ymm17
vfmadd213pd	%ymm5, %ymm12, %ymm14
vfmadd213pd	%ymm5, %ymm12, %ymm15
vfmadd213pd	%ymm5, %ymm12, %ymm16
vfmadd213pd	%ymm5, %ymm12, %ymm17
vdivpd	%ymm6, %ymm14, %ymm14
vdivpd	%ymm6, %ymm15, %ymm15
vdivpd	%ymm6, %ymm16, %ymm16
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm14, -96(%rax,%rdx,8)
vmovupd	%ymm15, -64(%rax,%rdx,8)
vmovupd	%ymm16, -32(%rax,%rdx,8)
vmovupd	%ymm17, (%rax,%rdx,8)
addq	$32, %rdx
vpaddd	%xmm11, %xmm13, %xmm13
jmp	LBB0_2
