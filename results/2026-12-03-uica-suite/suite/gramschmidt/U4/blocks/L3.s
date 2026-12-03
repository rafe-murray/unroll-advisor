vpmullq	%ymm1, %ymm3, %ymm4
kxnorw	%k0, %k0, %k1
vpxor	%xmm5, %xmm5, %xmm5
vgatherqpd	(%rbx,%ymm4), %ymm5 {%k1}
vdivpd	%ymm2, %ymm5, %ymm5
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm5, (%r9,%ymm4) {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
vgatherqpd	38400(%rbx,%ymm4), %ymm5 {%k1}
vdivpd	%ymm2, %ymm5, %ymm5
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm5, 38400(%r9,%ymm4) {%k1}
testq	%r14, %r14
je	LBB0_14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
vgatherqpd	76800(%rbx,%ymm4), %ymm5 {%k1}
vdivpd	%ymm2, %ymm5, %ymm5
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm5, 76800(%r9,%ymm4) {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
vgatherqpd	115200(%rbx,%ymm4), %ymm5 {%k1}
vdivpd	%ymm2, %ymm5, %ymm5
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm5, 115200(%r9,%ymm4) {%k1}
vpaddq	%ymm7, %ymm3, %ymm3
addq	$-16, %r14
jmp	LBB0_23
