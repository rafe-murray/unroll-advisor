vmovsd	-56(%rax,%r11,8), %xmm1
vfnmadd231sd	(%r14), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r10,8)
vmovsd	-48(%rax,%r11,8), %xmm1
vfnmadd132sd	16000(%r14), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r10,8)
vmovsd	-40(%rax,%r11,8), %xmm0
vfnmadd132sd	32000(%r14), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r10,8)
vmovsd	-32(%rax,%r11,8), %xmm1
vfnmadd132sd	48000(%r14), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r10,8)
vmovsd	-24(%rax,%r11,8), %xmm0
vfnmadd132sd	64000(%r14), %xmm1, %xmm0
vmovsd	%xmm0, (%r8,%r10,8)
vmovsd	-16(%rax,%r11,8), %xmm1
vfnmadd132sd	80000(%r14), %xmm0, %xmm1
vmovsd	%xmm1, (%r8,%r10,8)
vmovsd	-8(%rax,%r11,8), %xmm2
vfnmadd132sd	96000(%r14), %xmm1, %xmm2
vmovsd	%xmm2, (%r8,%r10,8)
vmovsd	(%rax,%r11,8), %xmm0
vfnmadd132sd	112000(%r14), %xmm2, %xmm0
vmovsd	%xmm0, (%r8,%r10,8)
addq	$8, %r11
addq	$128000, %r14
cmpq	%r11, %rdi
jne	LBB0_55
