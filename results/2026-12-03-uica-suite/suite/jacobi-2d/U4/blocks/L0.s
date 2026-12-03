vpaddd	%xmm4, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm5, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, -96(%rcx,%r9,8)
vpaddd	%xmm7, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm8, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, -96(%rdx,%r9,8)
cmpq	$1296, %r9
je	LBB0_4
vpaddd	%xmm9, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm5, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, -64(%rcx,%r9,8)
vpaddd	%xmm10, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm8, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, -64(%rdx,%r9,8)
vpaddd	%xmm11, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm5, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, -32(%rcx,%r9,8)
vpaddd	%xmm12, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm8, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, -32(%rdx,%r9,8)
vpaddd	%xmm13, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm5, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, (%rcx,%r9,8)
vpaddd	%xmm14, %xmm17, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vfmadd213pd	%ymm8, %ymm16, %ymm18
vdivpd	%ymm6, %ymm18, %ymm18
vmovupd	%ymm18, (%rdx,%r9,8)
addq	$16, %r9
vpaddd	%xmm15, %xmm17, %xmm17
jmp	LBB0_12
