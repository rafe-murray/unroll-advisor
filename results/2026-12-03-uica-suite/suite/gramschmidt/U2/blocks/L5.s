vpmullq	%ymm1, %ymm3, %ymm4
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
kxnorw	%k0, %k0, %k2
vgatherqpd	(%rbx,%ymm4), %ymm5 {%k1}
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	(%r10,%ymm4), %ymm6 {%k2}
vfnmadd213pd	%ymm5, %ymm2, %ymm6
kxnorw	%k0, %k0, %k1
kxnorw	%k0, %k0, %k2
vxorpd	%xmm5, %xmm5, %xmm5
kxnorw	%k0, %k0, %k3
vscatterqpd	%ymm6, (%rbx,%ymm4) {%k1}
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	38400(%rbx,%ymm4), %ymm5 {%k2}
vgatherqpd	38400(%r10,%ymm4), %ymm6 {%k3}
vfnmadd213pd	%ymm5, %ymm2, %ymm6
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm6, 38400(%rbx,%ymm4) {%k1}
vpaddq	%ymm7, %ymm3, %ymm3
addq	$-8, %r14
jne	LBB0_24
