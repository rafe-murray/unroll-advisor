vmulpd	-96(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-64(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-32(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -96(%rcx,%r10,8)
vmovupd	%ymm3, -64(%rcx,%r10,8)
vmovupd	%ymm4, -32(%rcx,%r10,8)
vmovupd	%ymm5, (%rcx,%r10,8)
addq	$16, %r10
cmpq	$1088, %r10
jne	LBB0_20
