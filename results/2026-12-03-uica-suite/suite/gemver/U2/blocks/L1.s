vmovupd	-96(%rdi,%rdx,8), %ymm2
vmovupd	-64(%rdi,%rdx,8), %ymm3
vfmadd213pd	-96(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-64(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-96(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-64(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -96(%rcx,%rdx,8)
vmovupd	%ymm3, -64(%rcx,%rdx,8)
vmovupd	-32(%rdi,%rdx,8), %ymm2
vmovupd	(%rdi,%rdx,8), %ymm3
vfmadd213pd	-32(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-32(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -32(%rcx,%rdx,8)
vmovupd	%ymm3, (%rcx,%rdx,8)
addq	$16, %rdx
cmpq	$2012, %rdx
jne	LBB0_9
