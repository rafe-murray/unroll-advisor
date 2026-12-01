vmulsd	(%r13,%r9,8), %xmm1, %xmm7
vmovsd	-24000(%rsi), %xmm8
vfmadd213sd	(%rdi,%r10,8), %xmm7, %xmm8
vmovsd	%xmm8, (%rdi,%r10,8)
vmulsd	(%r13,%r9,8), %xmm1, %xmm7
vmovsd	-16000(%rsi), %xmm8
vfmadd213sd	8(%rdi,%r10,8), %xmm7, %xmm8
vmovsd	%xmm8, 8(%rdi,%r10,8)
vmulsd	(%r13,%r9,8), %xmm1, %xmm7
vmovsd	-8000(%rsi), %xmm8
vfmadd213sd	16(%rdi,%r10,8), %xmm7, %xmm8
vmovsd	%xmm8, 16(%rdi,%r10,8)
vmulsd	(%r13,%r9,8), %xmm1, %xmm7
vmovsd	(%rsi), %xmm8
vfmadd213sd	24(%rdi,%r10,8), %xmm7, %xmm8
vmovsd	%xmm8, 24(%rdi,%r10,8)
addq	$4, %r10
addq	$32000, %rsi
cmpq	%r10, %rdx
jne	LBB0_46
