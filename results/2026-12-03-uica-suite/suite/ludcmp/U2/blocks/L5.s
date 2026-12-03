vmovdqu	-224(%rcx,%r9,8), %ymm0
vmovdqu	-192(%rcx,%r9,8), %ymm1
vmovdqu	-160(%rcx,%r9,8), %ymm2
vmovdqu	-128(%rcx,%r9,8), %ymm3
vmovdqu	%ymm0, -224(%rdx,%r9,8)
vmovdqu	%ymm1, -192(%rdx,%r9,8)
vmovdqu	%ymm2, -160(%rdx,%r9,8)
vmovdqu	%ymm3, -128(%rdx,%r9,8)
cmpq	$1984, %r9
je	LBB0_42
vmovdqu	-96(%rcx,%r9,8), %ymm0
vmovdqu	-64(%rcx,%r9,8), %ymm1
vmovdqu	-32(%rcx,%r9,8), %ymm2
vmovdqu	(%rcx,%r9,8), %ymm3
vmovdqu	%ymm0, -96(%rdx,%r9,8)
vmovdqu	%ymm1, -64(%rdx,%r9,8)
vmovdqu	%ymm2, -32(%rdx,%r9,8)
vmovdqu	%ymm3, (%rdx,%r9,8)
addq	$32, %r9
jmp	LBB0_36
