vmovsd	(%r14), %xmm3
vmovsd	(%r15), %xmm4
vfmadd213sd	-32(%r10,%r13,8), %xmm3, %xmm4
vmovsd	%xmm4, -32(%r10,%r13,8)
vmovsd	(%r14), %xmm3
vmovsd	16000(%r15), %xmm4
vfmadd213sd	-24(%r10,%r13,8), %xmm3, %xmm4
vmovsd	%xmm4, -24(%r10,%r13,8)
vmovsd	(%r14), %xmm3
vmovsd	32000(%r15), %xmm4
vfmadd213sd	-16(%r10,%r13,8), %xmm3, %xmm4
vmovsd	%xmm4, -16(%r10,%r13,8)
vmovsd	(%r14), %xmm3
vmovsd	48000(%r15), %xmm4
vfmadd213sd	-8(%r10,%r13,8), %xmm3, %xmm4
vmovsd	%xmm4, -8(%r10,%r13,8)
vmovsd	(%r14), %xmm3
vmovsd	64000(%r15), %xmm4
vfmadd213sd	(%r10,%r13,8), %xmm3, %xmm4
vmovsd	%xmm4, (%r10,%r13,8)
addq	$5, %r13
addq	$80000, %r15
cmpq	$2000, %r13
jne	LBB0_21
