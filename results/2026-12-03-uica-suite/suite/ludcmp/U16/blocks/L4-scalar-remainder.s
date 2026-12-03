vmovsd	(%r14), %xmm3
vmovsd	(%rdi), %xmm4
vfmadd213sd	-32(%r10,%rcx,8), %xmm3, %xmm4
vmovsd	%xmm4, -32(%r10,%rcx,8)
vmovsd	(%r14), %xmm3
vmovsd	16000(%rdi), %xmm4
vfmadd213sd	-24(%r10,%rcx,8), %xmm3, %xmm4
vmovsd	%xmm4, -24(%r10,%rcx,8)
vmovsd	(%r14), %xmm3
vmovsd	32000(%rdi), %xmm4
vfmadd213sd	-16(%r10,%rcx,8), %xmm3, %xmm4
vmovsd	%xmm4, -16(%r10,%rcx,8)
vmovsd	(%r14), %xmm3
vmovsd	48000(%rdi), %xmm4
vfmadd213sd	-8(%r10,%rcx,8), %xmm3, %xmm4
vmovsd	%xmm4, -8(%r10,%rcx,8)
vmovsd	(%r14), %xmm3
vmovsd	64000(%rdi), %xmm4
vfmadd213sd	(%r10,%rcx,8), %xmm3, %xmm4
vmovsd	%xmm4, (%r10,%rcx,8)
addq	$5, %rcx
addq	$80000, %rdi
cmpq	$2000, %rcx
jne	LBB0_32
