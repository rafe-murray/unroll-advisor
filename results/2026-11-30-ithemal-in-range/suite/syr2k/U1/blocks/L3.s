vpmullq	%ymm7, %ymm12, %ymm13
kxnorw	%k0, %k0, %k1
vpxor	%xmm14, %xmm14, %xmm14
vgatherqpd	(%r15,%ymm13), %ymm14 {%k1}
kxnorw	%k0, %k0, %k1
vpxor	%xmm15, %xmm15, %xmm15
vgatherqpd	(%r13,%ymm13), %ymm15 {%k1}
vmulpd	%ymm8, %ymm14, %ymm13
vmulpd	%ymm8, %ymm15, %ymm14
vmulpd	%ymm11, %ymm14, %ymm14
vfmadd231pd	%ymm13, %ymm10, %ymm14
vaddpd	(%rdi,%rdx,8), %ymm14, %ymm13
vmovupd	%ymm13, (%rdi,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm16, %ymm12, %ymm12
cmpq	%rdx, %r8
jne	LBB0_31
