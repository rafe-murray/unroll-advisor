vmovsd	-40(%rdi,%r11,8), %xmm4
vsubsd	-9640(%rdi,%r11,8), %xmm4, %xmm4
vfmadd213sd	-40(%r8,%r11,8), %xmm0, %xmm4
vmovsd	%xmm4, -40(%r8,%r11,8)
vmovsd	-32(%rdi,%r11,8), %xmm4
vsubsd	-9632(%rdi,%r11,8), %xmm4, %xmm4
vfmadd213sd	-32(%r8,%r11,8), %xmm0, %xmm4
vmovsd	%xmm4, -32(%r8,%r11,8)
vmovsd	-24(%rdi,%r11,8), %xmm4
vsubsd	-9624(%rdi,%r11,8), %xmm4, %xmm4
vfmadd213sd	-24(%r8,%r11,8), %xmm0, %xmm4
vmovsd	%xmm4, -24(%r8,%r11,8)
vmovsd	-16(%rdi,%r11,8), %xmm4
vsubsd	-9616(%rdi,%r11,8), %xmm4, %xmm4
vfmadd213sd	-16(%r8,%r11,8), %xmm0, %xmm4
vmovsd	%xmm4, -16(%r8,%r11,8)
vmovsd	-8(%rdi,%r11,8), %xmm4
vsubsd	-9608(%rdi,%r11,8), %xmm4, %xmm4
vfmadd213sd	-8(%r8,%r11,8), %xmm0, %xmm4
vmovsd	%xmm4, -8(%r8,%r11,8)
vmovsd	(%rdi,%r11,8), %xmm4
vsubsd	-9600(%rdi,%r11,8), %xmm4, %xmm4
vfmadd213sd	(%r8,%r11,8), %xmm0, %xmm4
vmovsd	%xmm4, (%r8,%r11,8)
addq	$6, %r11
cmpq	$1200, %r11
jne	LBB0_21
