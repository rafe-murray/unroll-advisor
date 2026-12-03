vmovsd	-8000(%r15), %xmm3
vfmadd231sd	(%r14), %xmm3, %xmm2
vmovsd	%xmm2, (%rsi,%r11,8)
vmovsd	(%r15), %xmm3
vfmadd231sd	9600(%r14), %xmm3, %xmm2
vmovsd	%xmm2, (%rsi,%r11,8)
addq	$19200, %r14
addq	$16000, %r15
addq	$2, %rbx
jne	LBB0_26
