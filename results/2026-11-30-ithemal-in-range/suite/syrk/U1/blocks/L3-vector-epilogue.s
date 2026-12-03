vpmullq	%ymm3, %ymm8, %ymm9
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k1
vgatherqpd	(%r12,%ymm9), %ymm10 {%k1}
vfmadd213pd	(%rsi,%r15,8), %ymm7, %ymm10
vmovupd	%ymm10, (%rsi,%r15,8)
addq	$4, %r15
vpaddq	%ymm14, %ymm8, %ymm8
cmpq	%r15, %rdi
jne	LBB0_35
