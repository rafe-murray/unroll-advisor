vpmullq	%ymm1, %ymm3, %ymm4
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
kxnorw	%k0, %k0, %k2
vpxor	%xmm6, %xmm6, %xmm6
vgatherqpd	(%rbx,%ymm4), %ymm5 {%k1}
vgatherqpd	(%r9,%ymm4), %ymm6 {%k2}
vfnmadd213pd	%ymm5, %ymm2, %ymm6
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm6, (%rbx,%ymm4) {%k1}
vpaddq	%ymm7, %ymm3, %ymm3
addq	$-4, %r14
jne	LBB0_24
