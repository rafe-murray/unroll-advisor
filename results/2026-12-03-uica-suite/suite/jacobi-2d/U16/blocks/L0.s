vpaddd	LCPI0_1(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -480(%rcx,%r9,8)
vpaddd	LCPI0_4(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -480(%rdx,%r9,8)
vpaddd	LCPI0_6(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -448(%rcx,%r9,8)
vpaddd	LCPI0_7(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -448(%rdx,%r9,8)
vpaddd	LCPI0_8(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -416(%rcx,%r9,8)
vpaddd	%xmm12, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -416(%rdx,%r9,8)
vpaddd	%xmm13, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -384(%rcx,%r9,8)
vpaddd	%xmm14, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -384(%rdx,%r9,8)
vpaddd	%xmm15, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -352(%rcx,%r9,8)
vpaddd	%xmm16, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -352(%rdx,%r9,8)
cmpq	$1280, %r9
je	LBB0_4
vpaddd	LCPI0_14(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -320(%rcx,%r9,8)
vpaddd	LCPI0_15(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -320(%rdx,%r9,8)
vpaddd	LCPI0_16(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -288(%rcx,%r9,8)
vpaddd	LCPI0_17(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -288(%rdx,%r9,8)
vpaddd	LCPI0_18(%rip){1to4}, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -256(%rcx,%r9,8)
vpaddd	%xmm22, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -256(%rdx,%r9,8)
vpaddd	%xmm23, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -224(%rcx,%r9,8)
vpaddd	%xmm24, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -224(%rdx,%r9,8)
vpaddd	%xmm25, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -192(%rcx,%r9,8)
vpaddd	%xmm26, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -192(%rdx,%r9,8)
vpaddd	%xmm27, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -160(%rcx,%r9,8)
vpaddd	%xmm28, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -160(%rdx,%r9,8)
vpaddd	%xmm29, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -128(%rcx,%r9,8)
vpaddd	%xmm30, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -128(%rdx,%r9,8)
vpaddd	%xmm31, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -96(%rcx,%r9,8)
vpaddd	%xmm3, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -96(%rdx,%r9,8)
vpaddd	%xmm4, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -64(%rcx,%r9,8)
vpaddd	%xmm17, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -64(%rdx,%r9,8)
vpaddd	%xmm7, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -32(%rcx,%r9,8)
vpaddd	%xmm18, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, -32(%rdx,%r9,8)
vpaddd	%xmm19, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm5, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, (%rcx,%r9,8)
vpaddd	%xmm9, %xmm21, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vfmadd213pd	%ymm8, %ymm10, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, (%rdx,%r9,8)
addq	$64, %r9
vpaddd	%xmm20, %xmm21, %xmm21
jmp	LBB0_12
