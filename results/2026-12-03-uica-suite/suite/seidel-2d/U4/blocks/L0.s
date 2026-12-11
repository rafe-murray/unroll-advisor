vpaddd	%xmm1, %xmm21, %xmm22
vpaddd	%xmm2, %xmm21, %xmm23
vpaddd	%xmm3, %xmm21, %xmm24
vpaddd	%xmm4, %xmm21, %xmm25
vcvtdq2pd	%xmm22, %ymm22
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vfmadd213pd	%ymm5, %ymm20, %ymm22
vfmadd213pd	%ymm5, %ymm20, %ymm23
vfmadd213pd	%ymm5, %ymm20, %ymm24
vfmadd213pd	%ymm5, %ymm20, %ymm25
vdivpd	%ymm6, %ymm22, %ymm22
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm22, -480(%rax,%rdx,8)
vmovupd	%ymm23, -448(%rax,%rdx,8)
vdivpd	%ymm6, %ymm25, %ymm22
vmovupd	%ymm24, -416(%rax,%rdx,8)
vmovupd	%ymm22, -384(%rax,%rdx,8)
cmpq	$1984, %rdx
je	LBB0_4
vpaddd	%xmm7, %xmm21, %xmm22
vpaddd	%xmm8, %xmm21, %xmm23
vpaddd	%xmm9, %xmm21, %xmm24
vpaddd	%xmm10, %xmm21, %xmm25
vcvtdq2pd	%xmm22, %ymm22
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vfmadd213pd	%ymm5, %ymm20, %ymm22
vfmadd213pd	%ymm5, %ymm20, %ymm23
vfmadd213pd	%ymm5, %ymm20, %ymm24
vfmadd213pd	%ymm5, %ymm20, %ymm25
vdivpd	%ymm6, %ymm22, %ymm22
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm22, -352(%rax,%rdx,8)
vmovupd	%ymm23, -320(%rax,%rdx,8)
vmovupd	%ymm24, -288(%rax,%rdx,8)
vmovupd	%ymm25, -256(%rax,%rdx,8)
vpaddd	%xmm11, %xmm21, %xmm22
vpaddd	%xmm12, %xmm21, %xmm23
vpaddd	%xmm13, %xmm21, %xmm24
vpaddd	%xmm14, %xmm21, %xmm25
vcvtdq2pd	%xmm22, %ymm22
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vfmadd213pd	%ymm5, %ymm20, %ymm22
vfmadd213pd	%ymm5, %ymm20, %ymm23
vfmadd213pd	%ymm5, %ymm20, %ymm24
vfmadd213pd	%ymm5, %ymm20, %ymm25
vdivpd	%ymm6, %ymm22, %ymm22
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm22, -224(%rax,%rdx,8)
vmovupd	%ymm23, -192(%rax,%rdx,8)
vmovupd	%ymm24, -160(%rax,%rdx,8)
vmovupd	%ymm25, -128(%rax,%rdx,8)
vpaddd	%xmm15, %xmm21, %xmm22
vpaddd	%xmm16, %xmm21, %xmm23
vpaddd	%xmm17, %xmm21, %xmm24
vpaddd	%xmm18, %xmm21, %xmm25
vcvtdq2pd	%xmm22, %ymm22
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm25, %ymm25
vfmadd213pd	%ymm5, %ymm20, %ymm22
vfmadd213pd	%ymm5, %ymm20, %ymm23
vfmadd213pd	%ymm5, %ymm20, %ymm24
vfmadd213pd	%ymm5, %ymm20, %ymm25
vdivpd	%ymm6, %ymm22, %ymm22
vdivpd	%ymm6, %ymm23, %ymm23
vdivpd	%ymm6, %ymm24, %ymm24
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm22, -96(%rax,%rdx,8)
vmovupd	%ymm23, -64(%rax,%rdx,8)
vmovupd	%ymm24, -32(%rax,%rdx,8)
vmovupd	%ymm25, (%rax,%rdx,8)
addq	$64, %rdx
vpaddd	%xmm19, %xmm21, %xmm21
jmp	LBB0_2
