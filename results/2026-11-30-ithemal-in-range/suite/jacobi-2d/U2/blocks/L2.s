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
vmovupd	%ymm3, (%r8,%r15,8)
vmovupd	%ymm4, 32(%r8,%r15,8)
vmulpd	%ymm1, %ymm6, %ymm3
vmovupd	%ymm5, 64(%r8,%r15,8)
vmovupd	%ymm3, 96(%r8,%r15,8)
cmpq	$2581, %r15
je	LBB0_23
vmovupd	120(%r9,%r15,8), %ymm3
vmovupd	152(%r9,%r15,8), %ymm4
vmovupd	184(%r9,%r15,8), %ymm5
vmovupd	216(%r9,%r15,8), %ymm6
vaddpd	112(%r9,%r15,8), %ymm3, %ymm3
vaddpd	144(%r9,%r15,8), %ymm4, %ymm4
vaddpd	176(%r9,%r15,8), %ymm5, %ymm5
vaddpd	208(%r9,%r15,8), %ymm6, %ymm6
vaddpd	128(%r9,%r15,8), %ymm3, %ymm3
vaddpd	160(%r9,%r15,8), %ymm4, %ymm4
vaddpd	192(%r9,%r15,8), %ymm5, %ymm5
vaddpd	224(%r9,%r15,8), %ymm6, %ymm6
vaddpd	10520(%r9,%r15,8), %ymm3, %ymm3
vaddpd	10552(%r9,%r15,8), %ymm4, %ymm4
vaddpd	10584(%r9,%r15,8), %ymm5, %ymm5
vaddpd	10616(%r9,%r15,8), %ymm6, %ymm6
vaddpd	-10280(%r9,%r15,8), %ymm3, %ymm3
vaddpd	-10248(%r9,%r15,8), %ymm4, %ymm4
vaddpd	-10216(%r9,%r15,8), %ymm5, %ymm5
vaddpd	-10184(%r9,%r15,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmovupd	%ymm3, 128(%r8,%r15,8)
vmovupd	%ymm4, 160(%r8,%r15,8)
vmulpd	%ymm1, %ymm6, %ymm3
vmovupd	%ymm5, 192(%r8,%r15,8)
vmovupd	%ymm3, 224(%r8,%r15,8)
addq	$32, %r15
jmp	LBB0_21
