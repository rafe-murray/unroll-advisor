vmovsd	-56(%rax,%rsi,8), %xmm1
vmovsd	-48(%rax,%rsi,8), %xmm2
vfnmadd231sd	(%r12,%rsi,8), %xmm1, %xmm0
vfnmadd231sd	8(%r12,%rsi,8), %xmm2, %xmm0
vmovsd	-40(%rax,%rsi,8), %xmm1
vfnmadd132sd	16(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-32(%rax,%rsi,8), %xmm0
vfnmadd132sd	24(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-24(%rax,%rsi,8), %xmm1
vfnmadd132sd	32(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	-16(%rax,%rsi,8), %xmm0
vfnmadd132sd	40(%r12,%rsi,8), %xmm1, %xmm0
vmovsd	-8(%rax,%rsi,8), %xmm1
vfnmadd132sd	48(%r12,%rsi,8), %xmm0, %xmm1
vmovsd	(%rax,%rsi,8), %xmm0
vfnmadd132sd	56(%r12,%rsi,8), %xmm1, %xmm0
addq	$8, %rsi
cmpq	%rsi, %rdi
jne	LBB0_71
