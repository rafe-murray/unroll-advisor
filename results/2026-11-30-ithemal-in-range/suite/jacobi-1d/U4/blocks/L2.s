vmovupd	-496(%r14,%rdx,8), %ymm2
vmovupd	-464(%r14,%rdx,8), %ymm3
vmovupd	-432(%r14,%rdx,8), %ymm4
vmovupd	-400(%r14,%rdx,8), %ymm5
vaddpd	-488(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-456(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-424(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-392(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-480(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-448(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-416(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-384(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 8(%rbx,%rdx,8)
vmovupd	%ymm3, 40(%rbx,%rdx,8)
vmovupd	%ymm4, 72(%rbx,%rdx,8)
vmovupd	%ymm5, 104(%rbx,%rdx,8)
vmovupd	-368(%r14,%rdx,8), %ymm2
vmovupd	-336(%r14,%rdx,8), %ymm3
vmovupd	-304(%r14,%rdx,8), %ymm4
vmovupd	-272(%r14,%rdx,8), %ymm5
vaddpd	-360(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-328(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-296(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-264(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-352(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-320(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-288(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-256(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 136(%rbx,%rdx,8)
vmovupd	%ymm3, 168(%rbx,%rdx,8)
vmovupd	%ymm4, 200(%rbx,%rdx,8)
vmovupd	%ymm5, 232(%rbx,%rdx,8)
vmovupd	-240(%r14,%rdx,8), %ymm2
vmovupd	-208(%r14,%rdx,8), %ymm3
vmovupd	-176(%r14,%rdx,8), %ymm4
vmovupd	-144(%r14,%rdx,8), %ymm5
vaddpd	-232(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-200(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-168(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-136(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-224(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-192(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-160(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-128(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 264(%rbx,%rdx,8)
vmovupd	%ymm3, 296(%rbx,%rdx,8)
vmovupd	%ymm4, 328(%rbx,%rdx,8)
vmovupd	%ymm5, 360(%rbx,%rdx,8)
vmovupd	-112(%r14,%rdx,8), %ymm2
vmovupd	-80(%r14,%rdx,8), %ymm3
vmovupd	-48(%r14,%rdx,8), %ymm4
vmovupd	-16(%r14,%rdx,8), %ymm5
vaddpd	-104(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-72(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-40(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	-8(%r14,%rdx,8), %ymm5, %ymm5
vaddpd	-96(%r14,%rdx,8), %ymm2, %ymm2
vaddpd	-64(%r14,%rdx,8), %ymm3, %ymm3
vaddpd	-32(%r14,%rdx,8), %ymm4, %ymm4
vaddpd	(%r14,%rdx,8), %ymm5, %ymm5
vmulpd	%ymm0, %ymm2, %ymm2
vmulpd	%ymm0, %ymm3, %ymm3
vmulpd	%ymm0, %ymm4, %ymm4
vmulpd	%ymm0, %ymm5, %ymm5
vmovupd	%ymm2, 392(%rbx,%rdx,8)
vmovupd	%ymm3, 424(%rbx,%rdx,8)
vmovupd	%ymm4, 456(%rbx,%rdx,8)
vmovupd	%ymm5, 488(%rbx,%rdx,8)
addq	$64, %rdx
cmpq	$1984, %rdx
jne	LBB0_16
