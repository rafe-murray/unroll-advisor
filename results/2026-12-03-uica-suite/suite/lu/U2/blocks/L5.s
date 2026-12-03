vmovsd	-8(%rax,%r9,8), %xmm1
vmovapd	%xmm0, %xmm2
vfnmadd231sd	(%r11), %xmm1, %xmm2
vmovsd	%xmm2, (%rsi,%r8,8)
vmovsd	(%rax,%r9,8), %xmm0
vfnmadd132sd	16000(%r11), %xmm2, %xmm0
vmovsd	%xmm0, (%rsi,%r8,8)
addq	$2, %r9
addq	$32000, %r11
cmpq	%r9, %r10
jne	LBB0_45
