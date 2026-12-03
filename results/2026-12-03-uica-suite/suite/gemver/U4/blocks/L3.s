vmovupd	-480(%r14,%rax,8), %ymm0
vmovupd	-448(%r14,%rax,8), %ymm1
vmovupd	-416(%r14,%rax,8), %ymm2
vmovupd	-384(%r14,%rax,8), %ymm3
vaddpd	-480(%r8,%rax,8), %ymm0, %ymm0
vaddpd	-448(%r8,%rax,8), %ymm1, %ymm1
vaddpd	-416(%r8,%rax,8), %ymm2, %ymm2
vaddpd	-384(%r8,%rax,8), %ymm3, %ymm3
vmovupd	%ymm0, -480(%r14,%rax,8)
vmovupd	%ymm1, -448(%r14,%rax,8)
vmovupd	%ymm2, -416(%r14,%rax,8)
vmovupd	%ymm3, -384(%r14,%rax,8)
cmpq	$2044, %rax
je	LBB0_22
vmovupd	-352(%r14,%rax,8), %ymm0
vmovupd	-320(%r14,%rax,8), %ymm1
vmovupd	-288(%r14,%rax,8), %ymm2
vmovupd	-256(%r14,%rax,8), %ymm3
vaddpd	-352(%r8,%rax,8), %ymm0, %ymm0
vaddpd	-320(%r8,%rax,8), %ymm1, %ymm1
vaddpd	-288(%r8,%rax,8), %ymm2, %ymm2
vaddpd	-256(%r8,%rax,8), %ymm3, %ymm3
vmovupd	%ymm0, -352(%r14,%rax,8)
vmovupd	%ymm1, -320(%r14,%rax,8)
vmovupd	%ymm2, -288(%r14,%rax,8)
vmovupd	%ymm3, -256(%r14,%rax,8)
vmovupd	-224(%r14,%rax,8), %ymm0
vmovupd	-192(%r14,%rax,8), %ymm1
vmovupd	-160(%r14,%rax,8), %ymm2
vmovupd	-128(%r14,%rax,8), %ymm3
vaddpd	-224(%r8,%rax,8), %ymm0, %ymm0
vaddpd	-192(%r8,%rax,8), %ymm1, %ymm1
vaddpd	-160(%r8,%rax,8), %ymm2, %ymm2
vaddpd	-128(%r8,%rax,8), %ymm3, %ymm3
vmovupd	%ymm0, -224(%r14,%rax,8)
vmovupd	%ymm1, -192(%r14,%rax,8)
vmovupd	%ymm2, -160(%r14,%rax,8)
vmovupd	%ymm3, -128(%r14,%rax,8)
vmovupd	-96(%r14,%rax,8), %ymm0
vmovupd	-64(%r14,%rax,8), %ymm1
vmovupd	-32(%r14,%rax,8), %ymm2
vmovupd	(%r14,%rax,8), %ymm3
vaddpd	-96(%r8,%rax,8), %ymm0, %ymm0
vaddpd	-64(%r8,%rax,8), %ymm1, %ymm1
vaddpd	-32(%r8,%rax,8), %ymm2, %ymm2
vaddpd	(%r8,%rax,8), %ymm3, %ymm3
vmovupd	%ymm0, -96(%r14,%rax,8)
vmovupd	%ymm1, -64(%r14,%rax,8)
vmovupd	%ymm2, -32(%r14,%rax,8)
vmovupd	%ymm3, (%r14,%rax,8)
addq	$64, %rax
jmp	LBB0_15
