vmovupd	(%rbx,%rdx,8), %ymm2
vmovupd	32(%rbx,%rdx,8), %ymm3
vmovupd	64(%rbx,%rdx,8), %ymm4
vmovupd	96(%rbx,%rdx,8), %ymm5
vaddpd	8(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	40(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	72(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	104(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	16(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	48(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	80(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	112(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 8(%r14,%rdx,8)
vmovupd	%ymm3, 40(%r14,%rdx,8)
vmovupd	%ymm4, 72(%r14,%rdx,8)
vmovupd	%ymm5, 104(%r14,%rdx,8)
vmovupd	128(%rbx,%rdx,8), %ymm2
vmovupd	160(%rbx,%rdx,8), %ymm3
vmovupd	192(%rbx,%rdx,8), %ymm4
vmovupd	224(%rbx,%rdx,8), %ymm5
vaddpd	136(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	168(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	200(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	232(%rbx,%rdx,8), %ymm5, %ymm5
vaddpd	144(%rbx,%rdx,8), %ymm2, %ymm2
vaddpd	176(%rbx,%rdx,8), %ymm3, %ymm3
vaddpd	208(%rbx,%rdx,8), %ymm4, %ymm4
vaddpd	240(%rbx,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 136(%r14,%rdx,8)
vmovupd	%ymm3, 168(%r14,%rdx,8)
vmovupd	%ymm4, 200(%r14,%rdx,8)
vmovupd	%ymm5, 232(%r14,%rdx,8)
addq	$32, %rdx
cmpq	$1984, %rdx
jne	LBB0_8
