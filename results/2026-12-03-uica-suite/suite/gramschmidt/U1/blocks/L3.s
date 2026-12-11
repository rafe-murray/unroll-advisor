vpmullq	%ymm1, %ymm3, %ymm4
kxnorw	%k0, %k0, %k1
vpxor	%xmm5, %xmm5, %xmm5
vgatherqpd	(%rbx,%ymm4), %ymm5 {%k1}
vdivpd	%ymm2, %ymm5, %ymm5
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm5, (%r9,%ymm4) {%k1}
vpaddq	%ymm7, %ymm3, %ymm3
addq	$-4, %r14
jne	LBB0_15
