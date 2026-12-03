vmovsd	(%rsi,%r15,8), %xmm0
vmovsd	-24(%rdi,%rdx,8), %xmm1
vfmadd213sd	-24(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%r8,%r15,8), %xmm0
vfmadd132sd	-24(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, -24(%rcx,%rdx,8)
vmovsd	(%rsi,%r15,8), %xmm0
vmovsd	-16(%rdi,%rdx,8), %xmm1
vfmadd213sd	-16(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%r8,%r15,8), %xmm0
vfmadd132sd	-16(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, -16(%rcx,%rdx,8)
vmovsd	(%rsi,%r15,8), %xmm0
vmovsd	-8(%rdi,%rdx,8), %xmm1
vfmadd213sd	-8(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%r8,%r15,8), %xmm0
vfmadd132sd	-8(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, -8(%rcx,%rdx,8)
vmovsd	(%rsi,%r15,8), %xmm0
vmovsd	(%rdi,%rdx,8), %xmm1
vfmadd213sd	(%rcx,%rdx,8), %xmm0, %xmm1
vmovsd	(%r8,%r15,8), %xmm0
vfmadd132sd	(%r13,%rdx,8), %xmm1, %xmm0
vmovsd	%xmm0, (%rcx,%rdx,8)
addq	$4, %rdx
cmpq	$2003, %rdx
jne	LBB0_7
