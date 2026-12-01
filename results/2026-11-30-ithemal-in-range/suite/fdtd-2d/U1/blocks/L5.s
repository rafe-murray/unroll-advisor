vmovupd	-32(%r9,%rcx,8), %ymm4
vmovupd	(%r9,%rcx,8), %ymm5
vsubpd	-40(%r9,%rcx,8), %ymm4, %ymm4
vsubpd	-8(%r9,%rcx,8), %ymm5, %ymm5
vaddpd	-32(%r12,%rcx,8), %ymm4, %ymm4
vaddpd	(%r12,%rcx,8), %ymm5, %ymm5
vsubpd	-9632(%r12,%rcx,8), %ymm4, %ymm4
vsubpd	-9600(%r12,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-32(%rbx,%rcx,8), %ymm3, %ymm4
vfmadd213pd	(%rbx,%rcx,8), %ymm3, %ymm5
vmovupd	%ymm4, -32(%rbx,%rcx,8)
vmovupd	%ymm5, (%rbx,%rcx,8)
addq	$8, %rcx
cmpq	$1192, %rcx
jne	LBB0_32
