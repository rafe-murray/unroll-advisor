vmovsd	-56(%rax,%r11,8), %xmm1
vmovsd	-48(%rax,%r11,8), %xmm2
vfnmadd231sd	(%r14), %xmm1, %xmm0
vfnmadd231sd	16000(%r14), %xmm2, %xmm0
vmovsd	-40(%rax,%r11,8), %xmm1
vfnmadd132sd	32000(%r14), %xmm0, %xmm1
vmovsd	-32(%rax,%r11,8), %xmm0
vfnmadd132sd	48000(%r14), %xmm1, %xmm0
vmovsd	-24(%rax,%r11,8), %xmm1
vfnmadd132sd	64000(%r14), %xmm0, %xmm1
vmovsd	-16(%rax,%r11,8), %xmm0
vfnmadd132sd	80000(%r14), %xmm1, %xmm0
vmovsd	-8(%rax,%r11,8), %xmm1
vfnmadd132sd	96000(%r14), %xmm0, %xmm1
vmovsd	(%rax,%r11,8), %xmm0
vfnmadd132sd	112000(%r14), %xmm1, %xmm0
addq	$8, %r11
addq	$128000, %r14
cmpq	%r11, %rdi
jne	LBB0_53
