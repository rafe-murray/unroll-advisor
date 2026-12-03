vmovsd	-16(%rdi,%r11,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, -8(%rdi,%r11,8)
vmulsd	-8008(%r8,%r11,8), %xmm7, %xmm9
vfmadd231sd	-16008(%r8,%r11,8), %xmm2, %xmm9
vfmadd231sd	-8(%r8,%r11,8), %xmm2, %xmm9
vfmadd231sd	-16(%r9,%r11,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -8(%r9,%r11,8)
vmovsd	-8(%rdi,%r11,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, (%rdi,%r11,8)
vmulsd	-8000(%r8,%r11,8), %xmm7, %xmm9
vfmadd231sd	-16000(%r8,%r11,8), %xmm2, %xmm9
vfmadd231sd	(%r8,%r11,8), %xmm2, %xmm9
vfmadd231sd	-8(%r9,%r11,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%r9,%r11,8)
addq	$2, %r11
cmpq	$998, %r11
jne	LBB0_17
