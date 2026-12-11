vmovsd	-120(%rax,%rdx,8), %xmm1
vfnmadd132sd	(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-112(%rax,%rdx,8), %xmm0
vfnmadd132sd	8(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-104(%rax,%rdx,8), %xmm1
vfnmadd132sd	16(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-96(%rax,%rdx,8), %xmm0
vfnmadd132sd	24(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-88(%rax,%rdx,8), %xmm1
vfnmadd132sd	32(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-80(%rax,%rdx,8), %xmm0
vfnmadd132sd	40(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-72(%rax,%rdx,8), %xmm1
vfnmadd132sd	48(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-64(%rax,%rdx,8), %xmm0
vfnmadd132sd	56(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-56(%rax,%rdx,8), %xmm1
vfnmadd132sd	64(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-48(%rax,%rdx,8), %xmm0
vfnmadd132sd	72(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-40(%rax,%rdx,8), %xmm1
vfnmadd132sd	80(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-32(%rax,%rdx,8), %xmm0
vfnmadd132sd	88(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-24(%rax,%rdx,8), %xmm1
vfnmadd132sd	96(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-16(%rax,%rdx,8), %xmm0
vfnmadd132sd	104(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-8(%rax,%rdx,8), %xmm1
vfnmadd132sd	112(%r14,%rdx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	(%rax,%rdx,8), %xmm0
vfnmadd132sd	120(%r14,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
addq	$16, %rdx
cmpq	%rdx, %rsi
jne	LBB0_25
