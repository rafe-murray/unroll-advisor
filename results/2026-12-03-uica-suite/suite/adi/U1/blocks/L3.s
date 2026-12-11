vmovsd	-8(%r9,%r8,8), %xmm8
vfmadd132sd	%xmm5, %xmm6, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, (%r9,%r8,8)
vmulsd	-8000(%r10,%r8,8), %xmm7, %xmm9
vfmadd231sd	-16000(%r10,%r8,8), %xmm2, %xmm9
vfmadd231sd	(%r10,%r8,8), %xmm2, %xmm9
vfmadd231sd	-8(%r11,%r8,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, (%r11,%r8,8)
incq	%r8
cmpq	$998, %r8
jne	LBB0_17
