vpmullq	%ymm3, %ymm8, %ymm9
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
vgatherqpd	(%r10,%ymm9), %ymm10 {%k1}
vfmadd213pd	(%rdi,%r15,8), %ymm7, %ymm10
vmovupd	%ymm10, (%rdi,%r15,8)
addq	$4, %r15
vpaddq	%ymm14, %ymm8, %ymm8
cmpq	%r15, %r8
jne	LBB0_39
