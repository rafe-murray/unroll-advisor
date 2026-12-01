vmovsd	-56(%rax,%rdx), %xmm2
vmovsd	(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	-56(%rcx,%rdx), %xmm2
vmovsd	(%r12,%rdx), %xmm3
vfmadd213sd	(%r13,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r13,%rbx,8)
vmovsd	-48(%rax,%rdx), %xmm2
vmovsd	8(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	-48(%rcx,%rdx), %xmm2
vmovsd	8(%r12,%rdx), %xmm3
vfmadd213sd	(%r13,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r13,%rbx,8)
vmovsd	-40(%rax,%rdx), %xmm2
vmovsd	16(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	-40(%rcx,%rdx), %xmm2
vmovsd	16(%r12,%rdx), %xmm3
vfmadd213sd	(%r13,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r13,%rbx,8)
vmovsd	-32(%rax,%rdx), %xmm2
vmovsd	24(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	-32(%rcx,%rdx), %xmm3
vmovsd	24(%r12,%rdx), %xmm2
vfmadd213sd	(%r13,%rbx,8), %xmm3, %xmm2
vmovsd	%xmm2, (%r13,%rbx,8)
cmpq	$10368, %rdx
je	LBB0_12
vmovsd	-24(%rax,%rdx), %xmm2
vmovsd	32(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	-24(%rcx,%rdx), %xmm2
vmovsd	32(%r12,%rdx), %xmm3
vfmadd213sd	(%r13,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r13,%rbx,8)
vmovsd	-16(%rax,%rdx), %xmm2
vmovsd	40(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	-16(%rcx,%rdx), %xmm2
vmovsd	40(%r12,%rdx), %xmm3
vfmadd213sd	(%r13,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r13,%rbx,8)
vmovsd	-8(%rax,%rdx), %xmm2
vmovsd	48(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	-8(%rcx,%rdx), %xmm2
vmovsd	48(%r12,%rdx), %xmm3
vfmadd213sd	(%r13,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r13,%rbx,8)
vmovsd	(%rax,%rdx), %xmm2
vmovsd	56(%r12,%rdx), %xmm3
vfmadd213sd	(%r15,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r15,%rbx,8)
vmovsd	(%rcx,%rdx), %xmm2
vmovsd	56(%r12,%rdx), %xmm3
vfmadd213sd	(%r13,%rbx,8), %xmm2, %xmm3
vmovsd	%xmm3, (%r13,%rbx,8)
addq	$64, %rdx
jmp	LBB0_7
