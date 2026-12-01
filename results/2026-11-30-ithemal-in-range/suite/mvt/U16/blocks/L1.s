vmovsd	-120(%rax,%rcx,8), %xmm1
vfmadd132sd	-120(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-112(%rax,%rcx,8), %xmm0
vfmadd132sd	-112(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-104(%rax,%rcx,8), %xmm1
vfmadd132sd	-104(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-96(%rax,%rcx,8), %xmm0
vfmadd132sd	-96(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-88(%rax,%rcx,8), %xmm1
vfmadd132sd	-88(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-80(%rax,%rcx,8), %xmm0
vfmadd132sd	-80(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-72(%rax,%rcx,8), %xmm1
vfmadd132sd	-72(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-64(%rax,%rcx,8), %xmm0
vfmadd132sd	-64(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-56(%rax,%rcx,8), %xmm1
vfmadd132sd	-56(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-48(%rax,%rcx,8), %xmm0
vfmadd132sd	-48(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-40(%rax,%rcx,8), %xmm1
vfmadd132sd	-40(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-32(%rax,%rcx,8), %xmm0
vfmadd132sd	-32(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-24(%rax,%rcx,8), %xmm1
vfmadd132sd	-24(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	-16(%rax,%rcx,8), %xmm0
vfmadd132sd	-16(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
vmovsd	-8(%rax,%rcx,8), %xmm1
vfmadd132sd	-8(%r12,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rbx,8)
vmovsd	(%rax,%rcx,8), %xmm0
vfmadd132sd	(%r12,%rcx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%r14,%rbx,8)
addq	$16, %rcx
cmpq	$2015, %rcx
jne	LBB0_7
