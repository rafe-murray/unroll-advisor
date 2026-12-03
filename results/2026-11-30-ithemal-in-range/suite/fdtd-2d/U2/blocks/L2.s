vmovdqu	%ymm4, -224(%rbx,%rax,8)
vmovdqu	%ymm4, -192(%rbx,%rax,8)
vmovdqu	%ymm4, -160(%rbx,%rax,8)
vmovdqu	%ymm4, -128(%rbx,%rax,8)
cmpq	$1212, %rax
je	LBB0_13
vmovdqu	%ymm4, -96(%rbx,%rax,8)
vmovdqu	%ymm4, -64(%rbx,%rax,8)
vmovdqu	%ymm4, -32(%rbx,%rax,8)
vmovdqu	%ymm4, (%rbx,%rax,8)
addq	$32, %rax
jmp	LBB0_12
