vpmullq	%ymm3, %ymm8, %ymm9
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
vgatherqpd	(%r15,%ymm9), %ymm10 {%k1}
vfmadd213pd	(%r8,%rdi,8), %ymm7, %ymm10
vmovupd	%ymm10, (%r8,%rdi,8)
addq	$4, %rdi
vpaddq	%ymm14, %ymm8, %ymm8
cmpq	%rdi, %r9
jne	LBB0_43
