vmovupd	-32(%r15,%rdx,8), %ymm2
vmovupd	(%r15,%rdx,8), %ymm3
vfmadd213pd	-32(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-32(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -32(%rcx,%rdx,8)
vmovupd	%ymm3, (%rcx,%rdx,8)
addq	$8, %rdx
cmpq	$2004, %rdx
jne	LBB0_9
