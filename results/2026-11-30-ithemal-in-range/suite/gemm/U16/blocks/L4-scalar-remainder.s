vmulsd	(%r9,%r15,8), %xmm1, %xmm2
vmovsd	-32(%r11,%r12,8), %xmm3
vfmadd213sd	-32(%rsi,%r12,8), %xmm2, %xmm3
vmovsd	%xmm3, -32(%rsi,%r12,8)
vmulsd	(%r9,%r15,8), %xmm1, %xmm2
vmovsd	-24(%r11,%r12,8), %xmm3
vfmadd213sd	-24(%rsi,%r12,8), %xmm2, %xmm3
vmovsd	%xmm3, -24(%rsi,%r12,8)
vmulsd	(%r9,%r15,8), %xmm1, %xmm2
vmovsd	-16(%r11,%r12,8), %xmm3
vfmadd213sd	-16(%rsi,%r12,8), %xmm2, %xmm3
vmovsd	%xmm3, -16(%rsi,%r12,8)
vmulsd	(%r9,%r15,8), %xmm1, %xmm2
vmovsd	-8(%r11,%r12,8), %xmm3
vfmadd213sd	-8(%rsi,%r12,8), %xmm2, %xmm3
vmovsd	%xmm3, -8(%rsi,%r12,8)
vmulsd	(%r9,%r15,8), %xmm1, %xmm2
vmovsd	(%r11,%r12,8), %xmm3
vfmadd213sd	(%rsi,%r12,8), %xmm2, %xmm3
vmovsd	%xmm3, (%rsi,%r12,8)
addq	$5, %r12
cmpq	$1100, %r12
jne	LBB0_22
