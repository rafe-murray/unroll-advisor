vmovsd	(%rdi,%rbx), %xmm1
vfmadd231sd	-67200(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	9600(%rdi,%rbx), %xmm1
vfmadd132sd	-57600(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	19200(%rdi,%rbx), %xmm0
vfmadd132sd	-48000(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	28800(%rdi,%rbx), %xmm1
vfmadd132sd	-38400(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	38400(%rdi,%rbx), %xmm0
vfmadd132sd	-28800(%r10,%rbx), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
vmovsd	48000(%rdi,%rbx), %xmm1
vfmadd132sd	-19200(%r10,%rbx), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r11,8)
vmovsd	57600(%rdi,%rbx), %xmm2
vfmadd132sd	-9600(%r10,%rbx), %xmm1, %xmm2
vmovsd	%xmm2, (%r8,%r11,8)
vmovsd	67200(%rdi,%rbx), %xmm0
vfmadd132sd	(%r10,%rbx), %xmm2, %xmm0
vmovsd	%xmm0, (%r8,%r11,8)
addq	$76800, %rbx
cmpq	$13440000, %rbx
jne	LBB0_25
