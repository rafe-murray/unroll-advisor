vpaddd	LCPI0_1(%rip){1to4}, %xmm7, %xmm8
vpaddd	LCPI0_2(%rip){1to4}, %xmm7, %xmm9
vpaddd	LCPI0_3(%rip){1to4}, %xmm7, %xmm10
vpaddd	LCPI0_4(%rip){1to4}, %xmm7, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm8, -992(%rax,%rdx,8)
vmovupd	%ymm9, -960(%rax,%rdx,8)
vmovupd	%ymm10, -928(%rax,%rdx,8)
vmovupd	%ymm11, -896(%rax,%rdx,8)
vpaddd	LCPI0_7(%rip){1to4}, %xmm7, %xmm8
vpaddd	LCPI0_8(%rip){1to4}, %xmm7, %xmm9
vpaddd	LCPI0_9(%rip){1to4}, %xmm7, %xmm10
vpaddd	LCPI0_10(%rip){1to4}, %xmm7, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm8, -864(%rax,%rdx,8)
vmovupd	%ymm9, -832(%rax,%rdx,8)
vmovupd	%ymm10, -800(%rax,%rdx,8)
vmovupd	%ymm11, -768(%rax,%rdx,8)
vpaddd	LCPI0_11(%rip){1to4}, %xmm7, %xmm8
vpaddd	%xmm7, %xmm12, %xmm9
vpaddd	%xmm7, %xmm13, %xmm10
vpaddd	%xmm7, %xmm14, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm8, -736(%rax,%rdx,8)
vmovupd	%ymm9, -704(%rax,%rdx,8)
vmovupd	%ymm10, -672(%rax,%rdx,8)
vmovupd	%ymm11, -640(%rax,%rdx,8)
vpaddd	%xmm7, %xmm15, %xmm8
vpaddd	%xmm16, %xmm7, %xmm9
vpaddd	%xmm17, %xmm7, %xmm10
vpaddd	%xmm18, %xmm7, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm8, -608(%rax,%rdx,8)
vmovupd	%ymm9, -576(%rax,%rdx,8)
vmovupd	%ymm10, -544(%rax,%rdx,8)
vmovupd	%ymm11, -512(%rax,%rdx,8)
vpaddd	%xmm19, %xmm7, %xmm8
vpaddd	%xmm20, %xmm7, %xmm9
vpaddd	%xmm21, %xmm7, %xmm10
vpaddd	%xmm22, %xmm7, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vmovupd	%ymm8, -480(%rax,%rdx,8)
vmovupd	%ymm9, -448(%rax,%rdx,8)
vdivpd	%ymm6, %ymm11, %ymm8
vmovupd	%ymm10, -416(%rax,%rdx,8)
vmovupd	%ymm8, -384(%rax,%rdx,8)
cmpq	$1920, %rdx
je	LBB0_4
vpaddd	%xmm23, %xmm7, %xmm8
vpaddd	%xmm24, %xmm7, %xmm9
vpaddd	%xmm25, %xmm7, %xmm10
vpaddd	%xmm26, %xmm7, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm8, -352(%rax,%rdx,8)
vmovupd	%ymm9, -320(%rax,%rdx,8)
vmovupd	%ymm10, -288(%rax,%rdx,8)
vmovupd	%ymm11, -256(%rax,%rdx,8)
vpaddd	%xmm27, %xmm7, %xmm8
vpaddd	%xmm28, %xmm7, %xmm9
vpaddd	%xmm29, %xmm7, %xmm10
vpaddd	%xmm30, %xmm7, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm8, -224(%rax,%rdx,8)
vmovupd	%ymm9, -192(%rax,%rdx,8)
vmovupd	%ymm10, -160(%rax,%rdx,8)
vmovupd	%ymm11, -128(%rax,%rdx,8)
vpaddd	%xmm31, %xmm7, %xmm8
vpaddd	%xmm0, %xmm7, %xmm9
vpaddd	%xmm1, %xmm7, %xmm10
vpaddd	%xmm2, %xmm7, %xmm11
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm4, %ymm8
vfmadd213pd	%ymm5, %ymm4, %ymm9
vfmadd213pd	%ymm5, %ymm4, %ymm10
vfmadd213pd	%ymm5, %ymm4, %ymm11
vdivpd	%ymm6, %ymm8, %ymm8
vdivpd	%ymm6, %ymm9, %ymm9
vdivpd	%ymm6, %ymm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm8, -96(%rax,%rdx,8)
vmovupd	%ymm9, -64(%rax,%rdx,8)
vmovupd	%ymm10, -32(%rax,%rdx,8)
vmovupd	%ymm11, (%rax,%rdx,8)
subq	$-128, %rdx
vpaddd	%xmm3, %xmm7, %xmm7
jmp	LBB0_2
