vmovsd	(%rdi,%rbx), %xmm2
vmovsd	(%r10,%rsi,8), %xmm3
vfnmadd213sd	-28800(%rdx,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, -28800(%rdx,%rbx)
vmovsd	9600(%rdi,%rbx), %xmm2
vmovsd	(%r10,%rsi,8), %xmm3
vfnmadd213sd	-19200(%rdx,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, -19200(%rdx,%rbx)
vmovsd	19200(%rdi,%rbx), %xmm2
vmovsd	(%r10,%rsi,8), %xmm3
vfnmadd213sd	-9600(%rdx,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, -9600(%rdx,%rbx)
vmovsd	28800(%rdi,%rbx), %xmm2
vmovsd	(%r10,%rsi,8), %xmm3
vfnmadd213sd	(%rdx,%rbx), %xmm2, %xmm3
vmovsd	%xmm3, (%rdx,%rbx)
addq	$38400, %rbx
cmpq	$9600000, %rbx
jne	LBB0_20
