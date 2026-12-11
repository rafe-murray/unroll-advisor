vpmullq	%ymm1, %ymm3, %ymm4
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
vgatherqpd	(%rbx,%ymm4), %ymm5 {%k1}
kxnorw	%k0, %k0, %k1
vpxor	%xmm6, %xmm6, %xmm6
vgatherqpd	(%r9,%ymm4), %ymm6 {%k1}
vfnmadd213pd	%ymm5, %ymm2, %ymm6
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm6, (%rbx,%ymm4) {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
vgatherqpd	38400(%rbx,%ymm4), %ymm5 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	38400(%r9,%ymm4), %ymm6 {%k1}
vfnmadd213pd	%ymm5, %ymm2, %ymm6
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm6, 38400(%rbx,%ymm4) {%k1}
testq	%r14, %r14
je	LBB0_21
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
vgatherqpd	76800(%rbx,%ymm4), %ymm5 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	76800(%r9,%ymm4), %ymm6 {%k1}
vfnmadd213pd	%ymm5, %ymm2, %ymm6
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm6, 76800(%rbx,%ymm4) {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm5, %xmm5, %xmm5
vgatherqpd	115200(%rbx,%ymm4), %ymm5 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	115200(%r9,%ymm4), %ymm6 {%k1}
vfnmadd213pd	%ymm5, %ymm2, %ymm6
kxnorw	%k0, %k0, %k1
vscatterqpd	%ymm6, 115200(%rbx,%ymm4) {%k1}
vpaddq	%ymm7, %ymm3, %ymm3
addq	$-16, %r14
jmp	LBB0_26
