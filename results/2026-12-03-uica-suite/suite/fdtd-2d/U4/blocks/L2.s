vmovdqu	%ymm4, -480(%r14,%rax,8)
vmovdqu	%ymm4, -448(%r14,%rax,8)
vmovdqu	%ymm4, -416(%r14,%rax,8)
vmovdqu	%ymm4, -384(%r14,%rax,8)
vmovdqu	%ymm4, -352(%r14,%rax,8)
vmovdqu	%ymm4, -320(%r14,%rax,8)
vmovdqu	%ymm4, -288(%r14,%rax,8)
vmovdqu	%ymm4, -256(%r14,%rax,8)
vmovdqu	%ymm4, -224(%r14,%rax,8)
vmovdqu	%ymm4, -192(%r14,%rax,8)
vmovdqu	%ymm4, -160(%r14,%rax,8)
vmovdqu	%ymm4, -128(%r14,%rax,8)
cmpq	$1212, %rax
je	LBB0_13
vmovdqu	%ymm4, -96(%r14,%rax,8)
vmovdqu	%ymm4, -64(%r14,%rax,8)
vmovdqu	%ymm4, -32(%r14,%rax,8)
vmovdqu	%ymm4, (%r14,%rax,8)
addq	$64, %rax
jmp	LBB0_12
