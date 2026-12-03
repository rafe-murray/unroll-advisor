vmovupd	-224(%r15,%rdx,8), %ymm2
vmovupd	-192(%r15,%rdx,8), %ymm3
vfmadd213pd	-224(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-192(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-224(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-192(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -224(%rcx,%rdx,8)
vmovupd	%ymm3, -192(%rcx,%rdx,8)
vmovupd	-160(%r15,%rdx,8), %ymm2
vmovupd	-128(%r15,%rdx,8), %ymm3
vfmadd213pd	-160(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-128(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-160(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-128(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -160(%rcx,%rdx,8)
vmovupd	%ymm3, -128(%rcx,%rdx,8)
cmpq	$2012, %rdx
je	LBB0_8
vmovupd	-96(%r15,%rdx,8), %ymm2
vmovupd	-64(%r15,%rdx,8), %ymm3
vfmadd213pd	-96(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-64(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-96(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-64(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -96(%rcx,%rdx,8)
vmovupd	%ymm3, -64(%rcx,%rdx,8)
vmovupd	-32(%r15,%rdx,8), %ymm2
vmovupd	(%r15,%rdx,8), %ymm3
vfmadd213pd	-32(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-32(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -32(%rcx,%rdx,8)
vmovupd	%ymm3, (%rcx,%rdx,8)
addq	$32, %rdx
jmp	LBB0_18
