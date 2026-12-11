vmovsd	(%rdi,%rbx), %xmm1
vmovapd	%xmm0, %xmm2
vfmadd231sd	(%r11,%rbx), %xmm1, %xmm2
vmovsd	%xmm2, (%r8,%r10,8)
vmovsd	9600(%rdi,%rbx), %xmm0
vfmadd132sd	9600(%r11,%rbx), %xmm2, %xmm0
vmovsd	%xmm0, (%r8,%r10,8)
addq	$19200, %rbx
cmpq	$13440000, %rbx
jne	LBB0_31
