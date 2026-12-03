vmovupd	-224(%r14,%rax,8), %ymm0
vmovupd	-192(%r14,%rax,8), %ymm1
vmovupd	-160(%r14,%rax,8), %ymm2
vmovupd	-128(%r14,%rax,8), %ymm3
vaddpd	-224(%r9,%rax,8), %ymm0, %ymm0
vaddpd	-192(%r9,%rax,8), %ymm1, %ymm1
vaddpd	-160(%r9,%rax,8), %ymm2, %ymm2
vaddpd	-128(%r9,%rax,8), %ymm3, %ymm3
vmovupd	%ymm0, -224(%r14,%rax,8)
vmovupd	%ymm1, -192(%r14,%rax,8)
vmovupd	%ymm2, -160(%r14,%rax,8)
vmovupd	%ymm3, -128(%r14,%rax,8)
cmpq	$2012, %rax
je	LBB0_23
vmovupd	-96(%r14,%rax,8), %ymm0
vmovupd	-64(%r14,%rax,8), %ymm1
vmovupd	-32(%r14,%rax,8), %ymm2
vmovupd	(%r14,%rax,8), %ymm3
vaddpd	-96(%r9,%rax,8), %ymm0, %ymm0
vaddpd	-64(%r9,%rax,8), %ymm1, %ymm1
vaddpd	-32(%r9,%rax,8), %ymm2, %ymm2
vaddpd	(%r9,%rax,8), %ymm3, %ymm3
vmovupd	%ymm0, -96(%r14,%rax,8)
vmovupd	%ymm1, -64(%r14,%rax,8)
vmovupd	%ymm2, -32(%r14,%rax,8)
vmovupd	%ymm3, (%r14,%rax,8)
addq	$32, %rax
jmp	LBB0_19
