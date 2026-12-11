vpaddd	%xmm4, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -224(%rcx,%r9,8)
vpaddd	%xmm7, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -224(%rdx,%r9,8)
vpaddd	%xmm9, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -192(%rcx,%r9,8)
vpaddd	%xmm10, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -192(%rdx,%r9,8)
vpaddd	%xmm11, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -160(%rcx,%r9,8)
vpaddd	%xmm12, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -160(%rdx,%r9,8)
vpaddd	%xmm13, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -128(%rcx,%r9,8)
vpaddd	%xmm14, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -128(%rdx,%r9,8)
vpaddd	%xmm15, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -96(%rcx,%r9,8)
vpaddd	%xmm16, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -96(%rdx,%r9,8)
cmpq	$1280, %r9
je	LBB0_4
vpaddd	%xmm17, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -64(%rcx,%r9,8)
vpaddd	%xmm18, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -64(%rdx,%r9,8)
vpaddd	%xmm19, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -32(%rcx,%r9,8)
vpaddd	%xmm20, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, -32(%rdx,%r9,8)
vpaddd	%xmm21, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm5, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, (%rcx,%r9,8)
vpaddd	%xmm22, %xmm25, %xmm26
vcvtdq2pd	%xmm26, %ymm26
vfmadd213pd	%ymm8, %ymm24, %ymm26
vdivpd	%ymm6, %ymm26, %ymm26
vmovupd	%ymm26, (%rdx,%r9,8)
addq	$32, %r9
vpaddd	%xmm23, %xmm25, %xmm25
jmp	LBB0_12
