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
addq	$16, %rdx
cmpq	$1984, %rdx
jne	LBB0_16
