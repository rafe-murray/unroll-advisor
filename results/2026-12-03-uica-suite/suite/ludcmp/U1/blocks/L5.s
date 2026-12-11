vmovdqu	-96(%rdx,%r9,8), %ymm0
vmovdqu	-64(%rdx,%r9,8), %ymm1
vmovdqu	-32(%rdx,%r9,8), %ymm2
vmovdqu	(%rdx,%r9,8), %ymm3
vmovdqu	%ymm0, -96(%rcx,%r9,8)
vmovdqu	%ymm1, -64(%rcx,%r9,8)
vmovdqu	%ymm2, -32(%rcx,%r9,8)
vmovdqu	%ymm3, (%rcx,%r9,8)
addq	$16, %r9
cmpq	$2000, %r9
jne	LBB0_33
