vmovupd	(%r9,%rax), %ymm0
vmovupd	32(%r9,%rax), %ymm1
vmovups	64(%r9,%rax), %ymm2
vmovups	96(%r9,%rax), %ymm3
vmovupd	%ymm0, (%rcx,%rax)
vmovupd	%ymm1, 32(%rcx,%rax)
vmovups	%ymm2, 64(%rcx,%rax)
vmovups	%ymm3, 96(%rcx,%rax)
subq	$-128, %rax
cmpq	%rax, %r12
jne	LBB0_20
