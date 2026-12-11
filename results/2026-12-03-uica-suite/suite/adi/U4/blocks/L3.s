vmovsd	-32(%rdi,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, -24(%rdi,%rbx,8)
vmulsd	-8024(%r8,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-16024(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	-24(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	-32(%r9,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -24(%r9,%rbx,8)
vmovsd	-24(%rdi,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, -16(%rdi,%rbx,8)
vmulsd	-8016(%r8,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-16016(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	-16(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	-24(%r9,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -16(%r9,%rbx,8)
cmpq	$996, %rbx
je	LBB0_26
vmovsd	-16(%rdi,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, -8(%rdi,%rbx,8)
vmulsd	-8008(%r8,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-16008(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	-8(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	-16(%r9,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, -8(%r9,%rbx,8)
vmovsd	-8(%rdi,%rbx,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, (%rdi,%rbx,8)
vmulsd	-8000(%r8,%rbx,8), %xmm7, %xmm9
vfmadd231sd	-16000(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	(%r8,%rbx,8), %xmm2, %xmm9
vfmadd231sd	-8(%r9,%rbx,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%r9,%rbx,8)
addq	$4, %rbx
jmp	LBB0_21
