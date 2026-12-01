vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-56(%rax,%rcx,8), %xmm1
vfmadd213sd	-56(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -56(%r14,%rcx,8)
vmovsd	-56(%rax,%rcx,8), %xmm0
vmovsd	-56(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-48(%rax,%rcx,8), %xmm1
vfmadd213sd	-48(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -48(%r14,%rcx,8)
vmovsd	-48(%rax,%rcx,8), %xmm0
vmovsd	-48(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-40(%rax,%rcx,8), %xmm1
vfmadd213sd	-40(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -40(%r14,%rcx,8)
vmovsd	-40(%rax,%rcx,8), %xmm0
vmovsd	-40(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-32(%rax,%rcx,8), %xmm1
vfmadd213sd	-32(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -32(%r14,%rcx,8)
vmovsd	-32(%rax,%rcx,8), %xmm0
vmovsd	-32(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
cmpq	$1903, %rcx
je	LBB0_12
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-24(%rax,%rcx,8), %xmm1
vfmadd213sd	-24(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -24(%r14,%rcx,8)
vmovsd	-24(%rax,%rcx,8), %xmm0
vmovsd	-24(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-16(%rax,%rcx,8), %xmm1
vfmadd213sd	-16(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -16(%r14,%rcx,8)
vmovsd	-16(%rax,%rcx,8), %xmm0
vmovsd	-16(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	-8(%rax,%rcx,8), %xmm1
vfmadd213sd	-8(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, -8(%r14,%rcx,8)
vmovsd	-8(%rax,%rcx,8), %xmm0
vmovsd	-8(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vmovsd	(%r13,%rbx,8), %xmm0
vmovsd	(%rax,%rcx,8), %xmm1
vfmadd213sd	(%r14,%rcx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r14,%rcx,8)
vmovsd	(%rax,%rcx,8), %xmm0
vmovsd	(%r12,%rcx,8), %xmm1
vfmadd213sd	(%r15,%rbx,8), %xmm0, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
addq	$8, %rcx
jmp	LBB0_10
