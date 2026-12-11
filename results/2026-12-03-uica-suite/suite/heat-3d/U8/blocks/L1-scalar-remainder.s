vmovsd	116160(%rbx,%r10), %xmm4
vmovsd	231360(%rbx,%r10), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	960(%rbx,%r10), %xmm5, %xmm5
vmovsd	117120(%rbx,%r10), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	115200(%rbx,%r10), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	116168(%rbx,%r10), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	116152(%rbx,%r10), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, -8(%r13,%r10)
vmovsd	116168(%rbx,%r10), %xmm4
vmovsd	231368(%rbx,%r10), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	968(%rbx,%r10), %xmm5, %xmm5
vmovsd	117128(%rbx,%r10), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	115208(%rbx,%r10), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	116176(%rbx,%r10), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	116160(%rbx,%r10), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, (%r13,%r10)
addq	$-16, %r12
addq	$16, %rbx
addq	$16, %r13
cmpq	%r12, %r10
jne	LBB0_15
