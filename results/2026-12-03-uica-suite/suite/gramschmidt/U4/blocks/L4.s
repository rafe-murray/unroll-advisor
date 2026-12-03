vmovsd	(%rdi,%r14), %xmm3
vfmadd231sd	-28800(%rdx,%r14), %xmm3, %xmm2
vmovsd	%xmm2, (%r10,%rsi,8)
vmovsd	9600(%rdi,%r14), %xmm3
vfmadd132sd	-19200(%rdx,%r14), %xmm2, %xmm3
vmovsd	%xmm3, (%r10,%rsi,8)
vmovsd	19200(%rdi,%r14), %xmm4
vfmadd132sd	-9600(%rdx,%r14), %xmm3, %xmm4
vmovsd	%xmm4, (%r10,%rsi,8)
vmovsd	28800(%rdi,%r14), %xmm2
vfmadd132sd	(%rdx,%r14), %xmm4, %xmm2
vmovsd	%xmm2, (%r10,%rsi,8)
addq	$38400, %r14
cmpq	$9600000, %r14
jne	LBB0_17
