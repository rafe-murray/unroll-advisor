vmovupd	-8(%r9,%r15,8), %ymm3
vmovupd	24(%r9,%r15,8), %ymm4
vmovupd	56(%r9,%r15,8), %ymm5
vmovupd	88(%r9,%r15,8), %ymm6
vaddpd	-16(%r9,%r15,8), %ymm3, %ymm3
vaddpd	16(%r9,%r15,8), %ymm4, %ymm4
vaddpd	48(%r9,%r15,8), %ymm5, %ymm5
vaddpd	80(%r9,%r15,8), %ymm6, %ymm6
vaddpd	(%r9,%r15,8), %ymm3, %ymm3
vaddpd	32(%r9,%r15,8), %ymm4, %ymm4
vaddpd	64(%r9,%r15,8), %ymm5, %ymm5
vaddpd	96(%r9,%r15,8), %ymm6, %ymm6
vaddpd	10392(%r9,%r15,8), %ymm3, %ymm3
vaddpd	10424(%r9,%r15,8), %ymm4, %ymm4
vaddpd	10456(%r9,%r15,8), %ymm5, %ymm5
vaddpd	10488(%r9,%r15,8), %ymm6, %ymm6
vaddpd	-10408(%r9,%r15,8), %ymm3, %ymm3
vaddpd	-10376(%r9,%r15,8), %ymm4, %ymm4
vaddpd	-10344(%r9,%r15,8), %ymm5, %ymm5
vaddpd	-10312(%r9,%r15,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, (%r8,%r15,8)
vmovupd	%ymm4, 32(%r8,%r15,8)
vmovupd	%ymm5, 64(%r8,%r15,8)
vmovupd	%ymm6, 96(%r8,%r15,8)
addq	$16, %r15
cmpq	$2597, %r15
jne	LBB0_11
