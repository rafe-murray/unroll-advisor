vmovsd	(%r8,%r11), %xmm8
vmovsd	16000(%r10), %xmm9
vfmadd213sd	(%rsi,%r11), %xmm8, %xmm9
vmovsd	%xmm9, 8000(%r10)
vmovsd	-8(%r8,%r11), %xmm8
vfmadd213sd	-8(%rsi,%r11), %xmm9, %xmm8
vmovsd	%xmm8, (%r10)
addq	$-16, %r11
addq	$-16000, %r10
cmpq	$-7984, %r11
jne	LBB0_12
