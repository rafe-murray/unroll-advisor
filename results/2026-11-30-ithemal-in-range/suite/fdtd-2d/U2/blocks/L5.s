vmovupd	-96(%r12,%rcx,8), %ymm4
vmovupd	-64(%r12,%rcx,8), %ymm5
vsubpd	-104(%r12,%rcx,8), %ymm4, %ymm4
vsubpd	-72(%r12,%rcx,8), %ymm5, %ymm5
vaddpd	-96(%rbx,%rcx,8), %ymm4, %ymm4
vaddpd	-64(%rbx,%rcx,8), %ymm5, %ymm5
vsubpd	-9696(%rbx,%rcx,8), %ymm4, %ymm4
vsubpd	-9664(%rbx,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-96(%r10,%rcx,8), %ymm3, %ymm4
vfmadd213pd	-64(%r10,%rcx,8), %ymm3, %ymm5
vmovupd	%ymm4, -96(%r10,%rcx,8)
vmovupd	%ymm5, -64(%r10,%rcx,8)
cmpq	$1184, %rcx
je	LBB0_34
vmovupd	-32(%r12,%rcx,8), %ymm4
vmovupd	(%r12,%rcx,8), %ymm5
vsubpd	-40(%r12,%rcx,8), %ymm4, %ymm4
vsubpd	-8(%r12,%rcx,8), %ymm5, %ymm5
vaddpd	-32(%rbx,%rcx,8), %ymm4, %ymm4
vaddpd	(%rbx,%rcx,8), %ymm5, %ymm5
vsubpd	-9632(%rbx,%rcx,8), %ymm4, %ymm4
vsubpd	-9600(%rbx,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-32(%r10,%rcx,8), %ymm3, %ymm4
vfmadd213pd	(%r10,%rcx,8), %ymm3, %ymm5
vmovupd	%ymm4, -32(%r10,%rcx,8)
vmovupd	%ymm5, (%r10,%rcx,8)
addq	$16, %rcx
jmp	LBB0_33
