vpmullq	%ymm3, %ymm8, %ymm9
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
vgatherqpd	(%r10,%ymm9), %ymm10 {%k1}
kxnorw	%k0, %k0, %k1
vpxor	%xmm11, %xmm11, %xmm11
vgatherqpd	32000(%r10,%ymm9), %ymm11 {%k1}
kxnorw	%k0, %k0, %k1
vpxor	%xmm12, %xmm12, %xmm12
vgatherqpd	64000(%r10,%ymm9), %ymm12 {%k1}
kxnorw	%k0, %k0, %k1
vpxor	%xmm13, %xmm13, %xmm13
vgatherqpd	96000(%r10,%ymm9), %ymm13 {%k1}
vfmadd213pd	-224(%rax,%r15,8), %ymm7, %ymm10
vfmadd213pd	-192(%rax,%r15,8), %ymm7, %ymm11
vfmadd213pd	-160(%rax,%r15,8), %ymm7, %ymm12
vfmadd213pd	-128(%rax,%r15,8), %ymm7, %ymm13
vmovupd	%ymm10, -224(%rax,%r15,8)
vmovupd	%ymm11, -192(%rax,%r15,8)
vmovupd	%ymm12, -160(%rax,%r15,8)
vmovupd	%ymm13, -128(%rax,%r15,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
vgatherqpd	128000(%r10,%ymm9), %ymm10 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm11, %xmm11, %xmm11
vgatherqpd	160000(%r10,%ymm9), %ymm11 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	192000(%r10,%ymm9), %ymm12 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	224000(%r10,%ymm9), %ymm13 {%k1}
vfmadd213pd	-96(%rax,%r15,8), %ymm7, %ymm10
vfmadd213pd	-64(%rax,%r15,8), %ymm7, %ymm11
vfmadd213pd	-32(%rax,%r15,8), %ymm7, %ymm12
vfmadd213pd	(%rax,%r15,8), %ymm7, %ymm13
vmovupd	%ymm10, -96(%rax,%r15,8)
vmovupd	%ymm11, -64(%rax,%r15,8)
vmovupd	%ymm12, -32(%rax,%r15,8)
vmovupd	%ymm13, (%rax,%r15,8)
addq	$32, %r15
vpaddq	%ymm5, %ymm8, %ymm8
addq	$-2, %rsi
jne	LBB0_33
