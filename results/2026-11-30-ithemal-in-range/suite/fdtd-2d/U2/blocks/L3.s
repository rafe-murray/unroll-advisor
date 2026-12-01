vmovupd	-96(%r9,%rcx,8), %ymm4
vmovupd	-64(%r9,%rcx,8), %ymm5
vsubpd	-9696(%r9,%rcx,8), %ymm4, %ymm4
vsubpd	-9664(%r9,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-96(%r10,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-64(%r10,%rcx,8), %ymm1, %ymm5
vmovupd	%ymm4, -96(%r10,%rcx,8)
vmovupd	%ymm5, -64(%r10,%rcx,8)
vmovupd	-32(%r9,%rcx,8), %ymm4
vmovupd	(%r9,%rcx,8), %ymm5
vsubpd	-9632(%r9,%rcx,8), %ymm4, %ymm4
vsubpd	-9600(%r9,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-32(%r10,%rcx,8), %ymm1, %ymm4
vfmadd213pd	(%r10,%rcx,8), %ymm1, %ymm5
vmovupd	%ymm4, -32(%r10,%rcx,8)
vmovupd	%ymm5, (%r10,%rcx,8)
addq	$16, %rcx
cmpq	$1200, %rcx
jne	LBB0_15
