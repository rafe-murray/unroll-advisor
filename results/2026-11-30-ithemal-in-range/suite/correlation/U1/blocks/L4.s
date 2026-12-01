vmovsd	(%rdi,%rbx), %xmm1
vfmadd231sd	(%r11,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r10,8)
addq	$9600, %rbx
cmpq	$13440000, %rbx
jne	LBB0_34
