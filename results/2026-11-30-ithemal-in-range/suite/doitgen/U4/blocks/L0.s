vmovsd	-24(%r10,%r11,8), %xmm1
vfmadd231sd	(%r8), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rsi,8)
vmovsd	-16(%r10,%r11,8), %xmm1
vfmadd132sd	1280(%r8), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rsi,8)
vmovsd	-8(%r10,%r11,8), %xmm2
vfmadd132sd	2560(%r8), %xmm1, %xmm2
vmovsd	%xmm2, (%r9,%rsi,8)
vmovsd	(%r10,%r11,8), %xmm0
vfmadd132sd	3840(%r8), %xmm2, %xmm0
vmovsd	%xmm0, (%r9,%rsi,8)
addq	$4, %r11
addq	$5120, %r8
cmpq	%r11, %r15
jne	LBB0_8
