vmovdqu	%ymm4, -96(%rcx,%rax,8)
vmovdqu	%ymm4, -64(%rcx,%rax,8)
vmovdqu	%ymm4, -32(%rcx,%rax,8)
vmovdqu	%ymm4, (%rcx,%rax,8)
addq	$16, %rax
cmpq	$1212, %rax
jne	LBB0_11
