vmovsd	-120(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	-112(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
vmovsd	-104(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	-96(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
vmovsd	-88(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	-80(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
vmovsd	-72(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	-64(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
vmovsd	-56(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	-48(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
vmovsd	-40(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	-32(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
vmovsd	-24(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	-16(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
vmovsd	-8(%rdx,%r9,8), %xmm1
vfnmadd213sd	%xmm0, %xmm1, %xmm1
vmovsd	%xmm1, (%rdi,%rbx,8)
vmovsd	(%rdx,%r9,8), %xmm0
vfnmadd213sd	%xmm1, %xmm0, %xmm0
vmovsd	%xmm0, (%rdi,%rbx,8)
addq	$16, %r9
cmpq	%r9, %r8
jne	LBB0_45
