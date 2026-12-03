vmovsd	-120(%rax,%rsi,8), %xmm1
vmovsd	-112(%rax,%rsi,8), %xmm2
vfnmadd132sd	(%r12,%rsi,8), %xmm0, %xmm1
vfnmadd231sd	8(%r12,%rsi,8), %xmm2, %xmm1
vmovsd	-104(%rax,%rsi,8), %xmm0
vfnmadd132sd	16(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-96(%rax,%rsi,8), %xmm1
vfnmadd132sd	24(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-88(%rax,%rsi,8), %xmm0
vfnmadd132sd	32(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-80(%rax,%rsi,8), %xmm1
vfnmadd132sd	40(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-72(%rax,%rsi,8), %xmm0
vfnmadd132sd	48(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-64(%rax,%rsi,8), %xmm1
vfnmadd132sd	56(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-56(%rax,%rsi,8), %xmm0
vfnmadd132sd	64(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-48(%rax,%rsi,8), %xmm1
vfnmadd132sd	72(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-40(%rax,%rsi,8), %xmm0
vfnmadd132sd	80(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-32(%rax,%rsi,8), %xmm1
vfnmadd132sd	88(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-24(%rax,%rsi,8), %xmm0
vfnmadd132sd	96(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-16(%rax,%rsi,8), %xmm1
vfnmadd132sd	104(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-8(%rax,%rsi,8), %xmm2
vfnmadd132sd	112(%r12,%rsi,8), %xmm1, %xmm2
vmovsd	(%rax,%rsi,8), %xmm0
vfnmadd132sd	120(%r12,%rsi,8), %xmm2, %xmm0
addq	$16, %rsi
cmpq	%rsi, %rdi
jne	LBB0_71
