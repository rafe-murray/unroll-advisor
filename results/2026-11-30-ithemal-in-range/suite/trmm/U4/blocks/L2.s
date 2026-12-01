vmovsd	-24000(%rbx), %xmm3
vfmadd231sd	-9600(%rsi), %xmm3, %xmm2
vmovsd	%xmm2, (%r8,%r12,8)
vmovsd	-16000(%rbx), %xmm3
vfmadd132sd	(%rsi), %xmm2, %xmm3
vmovsd	%xmm3, (%r8,%r12,8)
vmovsd	-8000(%rbx), %xmm4
vfmadd132sd	9600(%rsi), %xmm3, %xmm4
vmovsd	%xmm4, (%r8,%r12,8)
vmovsd	(%rbx), %xmm2
vfmadd132sd	19200(%rsi), %xmm4, %xmm2
vmovsd	%xmm2, (%r8,%r12,8)
addq	$38400, %rsi
addq	$32000, %rbx
addq	$4, %r14
jne	LBB0_27
