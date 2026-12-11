vmovupd	-96(%rbx,%rax,8), %ymm0
vmovupd	-64(%rbx,%rax,8), %ymm1
vmovupd	-32(%rbx,%rax,8), %ymm2
vmovupd	(%rbx,%rax,8), %ymm3
vaddpd	-96(%rdx,%rax,8), %ymm0, %ymm0
vaddpd	-64(%rdx,%rax,8), %ymm1, %ymm1
vaddpd	-32(%rdx,%rax,8), %ymm2, %ymm2
vaddpd	(%rdx,%rax,8), %ymm3, %ymm3
vmovupd	%ymm0, -96(%rbx,%rax,8)
vmovupd	%ymm1, -64(%rbx,%rax,8)
vmovupd	%ymm2, -32(%rbx,%rax,8)
vmovupd	%ymm3, (%rbx,%rax,8)
addq	$16, %rax
cmpq	$2012, %rax
jne	LBB0_19
