vmovsd	-120(%rcx,%r11,8), %xmm1
vfmadd132sd	(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	-112(%rcx,%r11,8), %xmm0
vfmadd132sd	1280(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
vmovsd	-104(%rcx,%r11,8), %xmm1
vfmadd132sd	2560(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	-96(%rcx,%r11,8), %xmm0
vfmadd132sd	3840(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
vmovsd	-88(%rcx,%r11,8), %xmm1
vfmadd132sd	5120(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	-80(%rcx,%r11,8), %xmm0
vfmadd132sd	6400(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
vmovsd	-72(%rcx,%r11,8), %xmm1
vfmadd132sd	7680(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	-64(%rcx,%r11,8), %xmm0
vfmadd132sd	8960(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
vmovsd	-56(%rcx,%r11,8), %xmm1
vfmadd132sd	10240(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	-48(%rcx,%r11,8), %xmm0
vfmadd132sd	11520(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
vmovsd	-40(%rcx,%r11,8), %xmm1
vfmadd132sd	12800(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	-32(%rcx,%r11,8), %xmm0
vfmadd132sd	14080(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
vmovsd	-24(%rcx,%r11,8), %xmm1
vfmadd132sd	15360(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	-16(%rcx,%r11,8), %xmm0
vfmadd132sd	16640(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
vmovsd	-8(%rcx,%r11,8), %xmm1
vfmadd132sd	17920(%r13), %xmm0, %xmm1
vmovsd	%xmm1, (%r9,%rdx,8)
vmovsd	(%rcx,%r11,8), %xmm0
vfmadd132sd	19200(%r13), %xmm1, %xmm0
vmovsd	%xmm0, (%r9,%rdx,8)
addq	$16, %r11
addq	$20480, %r13
cmpq	%r11, %r15
jne	LBB0_8
