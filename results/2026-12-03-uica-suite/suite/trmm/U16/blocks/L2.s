vmovsd	-120000(%r8), %xmm3
vfmadd132sd	-67200(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	-112000(%r8), %xmm2
vfmadd132sd	-57600(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
vmovsd	-104000(%r8), %xmm3
vfmadd132sd	-48000(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	-96000(%r8), %xmm2
vfmadd132sd	-38400(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
vmovsd	-88000(%r8), %xmm3
vfmadd132sd	-28800(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	-80000(%r8), %xmm2
vfmadd132sd	-19200(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
vmovsd	-72000(%r8), %xmm3
vfmadd132sd	-9600(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	-64000(%r8), %xmm2
vfmadd132sd	(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
vmovsd	-56000(%r8), %xmm3
vfmadd132sd	9600(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	-48000(%r8), %xmm2
vfmadd132sd	19200(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
vmovsd	-40000(%r8), %xmm3
vfmadd132sd	28800(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	-32000(%r8), %xmm2
vfmadd132sd	38400(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
vmovsd	-24000(%r8), %xmm3
vfmadd132sd	48000(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	-16000(%r8), %xmm2
vfmadd132sd	57600(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
vmovsd	-8000(%r8), %xmm3
vfmadd132sd	67200(%r15), %xmm2, %xmm3
vmovsd	%xmm3, (%r11,%r12,8)
vmovsd	(%r8), %xmm2
vfmadd132sd	76800(%r15), %xmm3, %xmm2
vmovsd	%xmm2, (%r11,%r12,8)
addq	$153600, %r15
addq	$128000, %r8
addq	$16, %rsi
jne	LBB0_30
