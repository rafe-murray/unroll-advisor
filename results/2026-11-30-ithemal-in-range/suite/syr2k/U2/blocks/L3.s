vpmullq	%ymm7, %ymm12, %ymm13
kxnorw	%k0, %k0, %k1
vpxor	%xmm14, %xmm14, %xmm14
vgatherqpd	(%r10,%ymm13), %ymm14 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vgatherqpd	(%r8,%ymm13), %ymm15 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	(%r9,%r13,8), %ymm15, %ymm14
vmovupd	%ymm14, (%r9,%r13,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	32000(%r10,%ymm13), %ymm14 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vgatherqpd	32000(%r8,%ymm13), %ymm15 {%k1}
vmulpd	%ymm8, %ymm14, %ymm13
vmulpd	%ymm8, %ymm15, %ymm14
vmulpd	%ymm11, %ymm14, %ymm14
vfmadd231pd	%ymm13, %ymm10, %ymm14
vaddpd	32(%r9,%r13,8), %ymm14, %ymm13
vmovupd	%ymm13, 32(%r9,%r13,8)
addq	$8, %r13
vpaddq	%ymm16, %ymm12, %ymm12
addq	$-2, %rdi
jne	LBB0_35
