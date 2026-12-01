vmovsd	-40(%rcx,%r10,8), %xmm4
vsubsd	-9640(%rcx,%r10,8), %xmm4, %xmm4
vfmadd213sd	-40(%rdi,%r10,8), %xmm0, %xmm4
vmovsd	%xmm4, -40(%rdi,%r10,8)
vmovsd	-32(%rcx,%r10,8), %xmm4
vsubsd	-9632(%rcx,%r10,8), %xmm4, %xmm4
vfmadd213sd	-32(%rdi,%r10,8), %xmm0, %xmm4
vmovsd	%xmm4, -32(%rdi,%r10,8)
vmovsd	-24(%rcx,%r10,8), %xmm4
vsubsd	-9624(%rcx,%r10,8), %xmm4, %xmm4
vfmadd213sd	-24(%rdi,%r10,8), %xmm0, %xmm4
vmovsd	%xmm4, -24(%rdi,%r10,8)
vmovsd	-16(%rcx,%r10,8), %xmm4
vsubsd	-9616(%rcx,%r10,8), %xmm4, %xmm4
vfmadd213sd	-16(%rdi,%r10,8), %xmm0, %xmm4
vmovsd	%xmm4, -16(%rdi,%r10,8)
vmovsd	-8(%rcx,%r10,8), %xmm4
vsubsd	-9608(%rcx,%r10,8), %xmm4, %xmm4
vfmadd213sd	-8(%rdi,%r10,8), %xmm0, %xmm4
vmovsd	%xmm4, -8(%rdi,%r10,8)
vmovsd	(%rcx,%r10,8), %xmm4
vsubsd	-9600(%rcx,%r10,8), %xmm4, %xmm4
vfmadd213sd	(%rdi,%r10,8), %xmm0, %xmm4
vmovsd	%xmm4, (%rdi,%r10,8)
addq	$6, %r10
cmpq	$1200, %r10
jne	LBB0_19
