vmovsd	-56000(%rsi), %xmm3
vfmadd231sd	-28800(%r12), %xmm3, %xmm2
vmovsd	%xmm2, (%r8,%r14,8)
vmovsd	-48000(%rsi), %xmm3
vfmadd132sd	-19200(%r12), %xmm2, %xmm3
vmovsd	%xmm3, (%r8,%r14,8)
vmovsd	-40000(%rsi), %xmm2
vfmadd132sd	-9600(%r12), %xmm3, %xmm2
vmovsd	%xmm2, (%r8,%r14,8)
vmovsd	-32000(%rsi), %xmm3
vfmadd132sd	(%r12), %xmm2, %xmm3
vmovsd	%xmm3, (%r8,%r14,8)
vmovsd	-24000(%rsi), %xmm2
vfmadd132sd	9600(%r12), %xmm3, %xmm2
vmovsd	%xmm2, (%r8,%r14,8)
vmovsd	-16000(%rsi), %xmm3
vfmadd132sd	19200(%r12), %xmm2, %xmm3
vmovsd	%xmm3, (%r8,%r14,8)
vmovsd	-8000(%rsi), %xmm4
vfmadd132sd	28800(%r12), %xmm3, %xmm4
vmovsd	%xmm4, (%r8,%r14,8)
vmovsd	(%rsi), %xmm2
vfmadd132sd	38400(%r12), %xmm4, %xmm2
vmovsd	%xmm2, (%r8,%r14,8)
addq	$76800, %r12
addq	$64000, %rsi
addq	$8, %r15
jne	LBB0_28
