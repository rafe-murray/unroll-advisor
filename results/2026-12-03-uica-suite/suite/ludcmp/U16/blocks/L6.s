vmovsd	-120(%rax,%r11,8), %xmm1
vmovsd	-112(%rax,%r11,8), %xmm2
vfnmadd132sd	(%r13), %xmm0, %xmm1
vfnmadd231sd	16000(%r13), %xmm2, %xmm1
vmovsd	-104(%rax,%r11,8), %xmm0
vfnmadd132sd	32000(%r13), %xmm1, %xmm0
vmovsd	-96(%rax,%r11,8), %xmm1
vfnmadd132sd	48000(%r13), %xmm0, %xmm1
vmovsd	-88(%rax,%r11,8), %xmm0
vfnmadd132sd	64000(%r13), %xmm1, %xmm0
vmovsd	-80(%rax,%r11,8), %xmm1
vfnmadd132sd	80000(%r13), %xmm0, %xmm1
vmovsd	-72(%rax,%r11,8), %xmm0
vfnmadd132sd	96000(%r13), %xmm1, %xmm0
vmovsd	-64(%rax,%r11,8), %xmm1
vfnmadd132sd	112000(%r13), %xmm0, %xmm1
vmovsd	-56(%rax,%r11,8), %xmm0
vfnmadd132sd	128000(%r13), %xmm1, %xmm0
vmovsd	-48(%rax,%r11,8), %xmm1
vfnmadd132sd	144000(%r13), %xmm0, %xmm1
vmovsd	-40(%rax,%r11,8), %xmm0
vfnmadd132sd	160000(%r13), %xmm1, %xmm0
vmovsd	-32(%rax,%r11,8), %xmm1
vfnmadd132sd	176000(%r13), %xmm0, %xmm1
vmovsd	-24(%rax,%r11,8), %xmm0
vfnmadd132sd	192000(%r13), %xmm1, %xmm0
vmovsd	-16(%rax,%r11,8), %xmm1
vfnmadd132sd	208000(%r13), %xmm0, %xmm1
vmovsd	-8(%rax,%r11,8), %xmm2
vfnmadd132sd	224000(%r13), %xmm1, %xmm2
vmovsd	(%rax,%r11,8), %xmm0
vfnmadd132sd	240000(%r13), %xmm2, %xmm0
addq	$16, %r11
addq	$256000, %r13
cmpq	%r11, %r14
jne	LBB0_64
