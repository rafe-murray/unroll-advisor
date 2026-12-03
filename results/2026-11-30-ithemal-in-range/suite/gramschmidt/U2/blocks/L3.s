vpmullq	%ymm1, %ymm3, %ymm4
kxnorw	%k0, %k0, %k1
vpxor	%xmm5, %xmm5, %xmm5
vgatherqpd	(%rbx,%ymm4), %ymm5 {%k1}
vdivpd	%ymm2, %ymm5, %ymm5
kxnorw	%k0, %k0, %k1
kxnorw	%k0, %k0, %k2
vpxor	%xmm6, %xmm6, %xmm6
vscatterqpd	%ymm5, (%r10,%ymm4) {%k1}
vgatherqpd	38400(%rbx,%ymm4), %ymm6 {%k2}
vdivpd	%ymm2, %ymm6, %ymm5
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm5, 38400(%r10,%ymm4) {%k1}
vpaddq	%ymm7, %ymm3, %ymm3
addq	$-8, %r14
jne	LBB0_15
