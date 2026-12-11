vmovupd	-96(%rdx,%r14,8), %ymm3
vmovupd	-64(%rdx,%r14,8), %ymm4
vmovupd	-32(%rdx,%r14,8), %ymm5
vmovupd	(%rdx,%r14,8), %ymm6
vfmadd213pd	-96(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-64(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-32(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -96(%rcx,%r14,8)
vmovupd	%ymm4, -64(%rcx,%r14,8)
vmovupd	%ymm5, -32(%rcx,%r14,8)
vmovupd	%ymm6, (%rcx,%r14,8)
addq	$16, %r14
cmpq	$1088, %r14
jne	LBB0_26
