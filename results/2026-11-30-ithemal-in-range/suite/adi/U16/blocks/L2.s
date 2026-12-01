vmovsd	(%r14,%r12), %xmm8
vmovsd	128000(%r15), %xmm9
vfmadd213sd	(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 120000(%r15)
vmovsd	-8(%r14,%r12), %xmm8
vfmadd213sd	-8(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, 112000(%r15)
vmovsd	-16(%r14,%r12), %xmm9
vfmadd213sd	-16(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 104000(%r15)
vmovsd	-24(%r14,%r12), %xmm8
vfmadd213sd	-24(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, 96000(%r15)
vmovsd	-32(%r14,%r12), %xmm9
vfmadd213sd	-32(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 88000(%r15)
vmovsd	-40(%r14,%r12), %xmm8
vfmadd213sd	-40(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, 80000(%r15)
cmpq	$-7936, %r12
je	LBB0_17
vmovsd	-48(%r14,%r12), %xmm8
vmovsd	80000(%r15), %xmm9
vfmadd213sd	-48(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 72000(%r15)
vmovsd	-56(%r14,%r12), %xmm8
vfmadd213sd	-56(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, 64000(%r15)
vmovsd	-64(%r14,%r12), %xmm9
vfmadd213sd	-64(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 56000(%r15)
vmovsd	-72(%r14,%r12), %xmm8
vfmadd213sd	-72(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, 48000(%r15)
vmovsd	-80(%r14,%r12), %xmm9
vfmadd213sd	-80(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 40000(%r15)
vmovsd	-88(%r14,%r12), %xmm8
vfmadd213sd	-88(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, 32000(%r15)
vmovsd	-96(%r14,%r12), %xmm9
vfmadd213sd	-96(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 24000(%r15)
vmovsd	-104(%r14,%r12), %xmm8
vfmadd213sd	-104(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, 16000(%r15)
vmovsd	-112(%r14,%r12), %xmm9
vfmadd213sd	-112(%rsi,%r12), %xmm8, %xmm9
vmovsd	%xmm9, 8000(%r15)
vmovsd	-120(%r14,%r12), %xmm8
vfmadd213sd	-120(%rsi,%r12), %xmm9, %xmm8
vmovsd	%xmm8, (%r15)
addq	$-128, %r12
addq	$-128000, %r15
jmp	LBB0_15
