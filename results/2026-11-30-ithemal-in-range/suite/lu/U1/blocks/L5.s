vmovsd	(%rdx,%rbx,8), %xmm1
vfnmadd231sd	(%r11), %xmm1, %xmm0
vmovsd	%xmm0, (%rsi,%rdi,8)
incq	%rbx
addq	$16000, %r11
cmpq	%rbx, %rdi
jne	LBB0_39
