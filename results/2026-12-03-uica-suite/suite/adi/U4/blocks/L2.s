vmovsd	(%r8,%rbx), %xmm8
vmovsd	32000(%r10), %xmm9
vfmadd213sd	(%rsi,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, 24000(%r10)
vmovsd	-8(%r8,%rbx), %xmm8
vfmadd213sd	-8(%rsi,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, 16000(%r10)
cmpq	$-7968, %rbx
je	LBB0_17
vmovsd	-16(%r8,%rbx), %xmm8
vmovsd	16000(%r10), %xmm9
vfmadd213sd	-16(%rsi,%rbx), %xmm8, %xmm9
vmovsd	%xmm9, 8000(%r10)
vmovsd	-24(%r8,%rbx), %xmm8
vfmadd213sd	-24(%rsi,%rbx), %xmm9, %xmm8
vmovsd	%xmm8, (%r10)
addq	$-32, %rbx
addq	$-32000, %r10
jmp	LBB0_15
