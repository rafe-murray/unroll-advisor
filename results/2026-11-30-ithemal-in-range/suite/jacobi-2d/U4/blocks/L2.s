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
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 128(%r8,%r15,8)
vmovupd	%ymm4, 160(%r8,%r15,8)
vmovupd	%ymm5, 192(%r8,%r15,8)
vmovupd	%ymm6, 224(%r8,%r15,8)
vmovupd	248(%r9,%r15,8), %ymm3
vmovupd	280(%r9,%r15,8), %ymm4
vmovupd	312(%r9,%r15,8), %ymm5
vmovupd	344(%r9,%r15,8), %ymm6
vaddpd	240(%r9,%r15,8), %ymm3, %ymm3
vaddpd	272(%r9,%r15,8), %ymm4, %ymm4
vaddpd	304(%r9,%r15,8), %ymm5, %ymm5
vaddpd	336(%r9,%r15,8), %ymm6, %ymm6
vaddpd	256(%r9,%r15,8), %ymm3, %ymm3
vaddpd	288(%r9,%r15,8), %ymm4, %ymm4
vaddpd	320(%r9,%r15,8), %ymm5, %ymm5
vaddpd	352(%r9,%r15,8), %ymm6, %ymm6
vaddpd	10648(%r9,%r15,8), %ymm3, %ymm3
vaddpd	10680(%r9,%r15,8), %ymm4, %ymm4
vaddpd	10712(%r9,%r15,8), %ymm5, %ymm5
vaddpd	10744(%r9,%r15,8), %ymm6, %ymm6
vaddpd	-10152(%r9,%r15,8), %ymm3, %ymm3
vaddpd	-10120(%r9,%r15,8), %ymm4, %ymm4
vaddpd	-10088(%r9,%r15,8), %ymm5, %ymm5
vaddpd	-10056(%r9,%r15,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmulpd	%ymm1, %ymm6, %ymm6
vmovupd	%ymm3, 256(%r8,%r15,8)
vmovupd	%ymm4, 288(%r8,%r15,8)
vmovupd	%ymm5, 320(%r8,%r15,8)
vmovupd	%ymm6, 352(%r8,%r15,8)
vmovupd	376(%r9,%r15,8), %ymm3
vmovupd	408(%r9,%r15,8), %ymm4
vmovupd	440(%r9,%r15,8), %ymm5
vmovupd	472(%r9,%r15,8), %ymm6
vaddpd	368(%r9,%r15,8), %ymm3, %ymm3
vaddpd	400(%r9,%r15,8), %ymm4, %ymm4
vaddpd	432(%r9,%r15,8), %ymm5, %ymm5
vaddpd	464(%r9,%r15,8), %ymm6, %ymm6
vaddpd	384(%r9,%r15,8), %ymm3, %ymm3
vaddpd	416(%r9,%r15,8), %ymm4, %ymm4
vaddpd	448(%r9,%r15,8), %ymm5, %ymm5
vaddpd	480(%r9,%r15,8), %ymm6, %ymm6
vaddpd	10776(%r9,%r15,8), %ymm3, %ymm3
vaddpd	10808(%r9,%r15,8), %ymm4, %ymm4
vaddpd	10840(%r9,%r15,8), %ymm5, %ymm5
vaddpd	10872(%r9,%r15,8), %ymm6, %ymm6
vaddpd	-10024(%r9,%r15,8), %ymm3, %ymm3
vaddpd	-9992(%r9,%r15,8), %ymm4, %ymm4
vaddpd	-9960(%r9,%r15,8), %ymm5, %ymm5
vaddpd	-9928(%r9,%r15,8), %ymm6, %ymm6
vmulpd	%ymm1, %ymm3, %ymm3
vmulpd	%ymm1, %ymm4, %ymm4
vmulpd	%ymm1, %ymm5, %ymm5
vmovupd	%ymm3, 384(%r8,%r15,8)
vmovupd	%ymm4, 416(%r8,%r15,8)
vmulpd	%ymm1, %ymm6, %ymm3
vmovupd	%ymm5, 448(%r8,%r15,8)
vmovupd	%ymm3, 480(%r8,%r15,8)
addq	$64, %r15
jmp	LBB0_21
