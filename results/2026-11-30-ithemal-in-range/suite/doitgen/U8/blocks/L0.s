vmovsd	-56(%r13,%rdx,8), %xmm1
vfmadd231sd	(%rsi), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%r11,8)
vmovsd	-48(%r13,%rdx,8), %xmm1
vfmadd132sd	1280(%rsi), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%r11,8)
vmovsd	-40(%r13,%rdx,8), %xmm0
vfmadd132sd	2560(%rsi), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%r11,8)
vmovsd	-32(%r13,%rdx,8), %xmm1
vfmadd132sd	3840(%rsi), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%r11,8)
vmovsd	-24(%r13,%rdx,8), %xmm0
vfmadd132sd	5120(%rsi), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%r11,8)
vmovsd	-16(%r13,%rdx,8), %xmm1
vfmadd132sd	6400(%rsi), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%r11,8)
vmovsd	-8(%r13,%rdx,8), %xmm2
vfmadd132sd	7680(%rsi), %xmm1, %xmm2
vmovsd	%xmm2, (%r9,%r11,8)
vmovsd	(%r13,%rdx,8), %xmm0
vfmadd132sd	8960(%rsi), %xmm2, %xmm0
vmovsd	%xmm0, (%r9,%r11,8)
addq	$8, %rdx
addq	$10240, %rsi
cmpq	%rdx, %r15
jne	LBB0_8
