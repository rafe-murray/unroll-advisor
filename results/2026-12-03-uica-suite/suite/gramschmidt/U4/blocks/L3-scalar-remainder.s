vmovsd	(%r8,%rbx), %xmm2
vdivsd	(%r10,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, (%rdi,%rbx)
vmovsd	9600(%r8,%rbx), %xmm2
vdivsd	(%r10,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 9600(%rdi,%rbx)
vmovsd	19200(%r8,%rbx), %xmm2
vdivsd	(%r10,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 19200(%rdi,%rbx)
vmovsd	28800(%r8,%rbx), %xmm2
vdivsd	(%r10,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 28800(%rdi,%rbx)
vmovsd	38400(%r8,%rbx), %xmm2
vdivsd	(%r10,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 38400(%rdi,%rbx)
addq	$48000, %rbx
cmpq	$9600000, %rbx
jne	LBB0_13
