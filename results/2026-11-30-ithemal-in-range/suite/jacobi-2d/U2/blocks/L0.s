vpaddd	%xmm4, %xmm13, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vfmadd213pd	%ymm5, %ymm12, %ymm14
vdivpd	%ymm6, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rcx,%r9,8)
vpaddd	%xmm7, %xmm13, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vfmadd213pd	%ymm8, %ymm12, %ymm14
vdivpd	%ymm6, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rdx,%r9,8)
cmpq	$1296, %r9
je	LBB0_4
vpaddd	%xmm9, %xmm13, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vfmadd213pd	%ymm5, %ymm12, %ymm14
vdivpd	%ymm6, %ymm14, %ymm14
vmovupd	%ymm14, (%rcx,%r9,8)
vpaddd	%xmm10, %xmm13, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vfmadd213pd	%ymm8, %ymm12, %ymm14
vdivpd	%ymm6, %ymm14, %ymm14
vmovupd	%ymm14, (%rdx,%r9,8)
addq	$8, %r9
vpaddd	%xmm11, %xmm13, %xmm13
jmp	LBB0_12
