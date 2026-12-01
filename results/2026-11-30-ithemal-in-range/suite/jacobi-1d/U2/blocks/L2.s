vmovupd	(%r14,%rdx,8), %ymm2
vmovupd	32(%r14,%rdx,8), %ymm3
vmovupd	64(%r14,%rdx,8), %ymm4
vmovupd	96(%r14,%rdx,8), %ymm5
vaddpd	8(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	40(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	72(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	104(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	16(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	48(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	80(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	112(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 8(%rbx,%rdx,8)
vmovupd	%ymm3, 40(%rbx,%rdx,8)
vmovupd	%ymm4, 72(%rbx,%rdx,8)
vmovupd	%ymm5, 104(%rbx,%rdx,8)
vmovupd	128(%r14,%rdx,8), %ymm2
vmovupd	160(%r14,%rdx,8), %ymm3
vmovupd	192(%r14,%rdx,8), %ymm4
vmovupd	224(%r14,%rdx,8), %ymm5
vaddpd	136(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	168(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	200(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	232(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	144(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	176(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	208(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	240(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 136(%rbx,%rdx,8)
vmovupd	%ymm3, 168(%rbx,%rdx,8)
vmovupd	%ymm4, 200(%rbx,%rdx,8)
vmovupd	%ymm5, 232(%rbx,%rdx,8)
addq	$32, %rdx
cmpq	$1984, %rdx
jne	LBB0_16
