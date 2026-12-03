vmovsd	(%r8,%r14), %xmm8
vmovsd	64000(%rbx), %xmm9
vfmadd213sd	(%rsi,%r14), %xmm8, %xmm9
vmovsd	%xmm9, 56000(%rbx)
vmovsd	-8(%r8,%r14), %xmm8
vfmadd213sd	-8(%rsi,%r14), %xmm9, %xmm8
vmovsd	%xmm8, 48000(%rbx)
vmovsd	-16(%r8,%r14), %xmm9
vfmadd213sd	-16(%rsi,%r14), %xmm8, %xmm9
vmovsd	%xmm9, 40000(%rbx)
vmovsd	-24(%r8,%r14), %xmm8
vfmadd213sd	-24(%rsi,%r14), %xmm9, %xmm8
vmovsd	%xmm8, 32000(%rbx)
vmovsd	-32(%r8,%r14), %xmm9
vfmadd213sd	-32(%rsi,%r14), %xmm8, %xmm9
vmovsd	%xmm9, 24000(%rbx)
vmovsd	-40(%r8,%r14), %xmm8
vfmadd213sd	-40(%rsi,%r14), %xmm9, %xmm8
vmovsd	%xmm8, 16000(%rbx)
cmpq	$-7936, %r14
je	LBB0_17
vmovsd	-48(%r8,%r14), %xmm8
vmovsd	16000(%rbx), %xmm9
vfmadd213sd	-48(%rsi,%r14), %xmm8, %xmm9
vmovsd	%xmm9, 8000(%rbx)
vmovsd	-56(%r8,%r14), %xmm8
vfmadd213sd	-56(%rsi,%r14), %xmm9, %xmm8
vmovsd	%xmm8, (%rbx)
addq	$-64, %r14
addq	$-64000, %rbx
jmp	LBB0_15
