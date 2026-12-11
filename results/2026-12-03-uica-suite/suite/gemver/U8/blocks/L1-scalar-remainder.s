vmovsd	(%rsi,%r12,8), %xmm0
vmovsd	-24(%r15,%rdx,8), %xmm1
vfmadd213sd	-24(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%rdi,%r12,8), %xmm0
vfmadd132sd	-24(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, -24(%rcx,%rdx,8)
vmovsd	(%rsi,%r12,8), %xmm0
vmovsd	-16(%r15,%rdx,8), %xmm1
vfmadd213sd	-16(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%rdi,%r12,8), %xmm0
vfmadd132sd	-16(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, -16(%rcx,%rdx,8)
vmovsd	(%rsi,%r12,8), %xmm0
vmovsd	-8(%r15,%rdx,8), %xmm1
vfmadd213sd	-8(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%rdi,%r12,8), %xmm0
vfmadd132sd	-8(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, -8(%rcx,%rdx,8)
vmovsd	(%rsi,%r12,8), %xmm0
vmovsd	(%r15,%rdx,8), %xmm1
vfmadd213sd	(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%rdi,%r12,8), %xmm0
vfmadd132sd	(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rdx,8)
addq	$4, %rdx
cmpq	$2003, %rdx
jne	LBB0_8
