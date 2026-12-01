vpmullq	%ymm3, %ymm8, %ymm9
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k1
vgatherqpd	(%r12,%ymm9), %ymm10 {%k1}
vpxor	%xmm11, %xmm11, %xmm11
kxnorw	%k0, %k0, %k1
vgatherqpd	32000(%r12,%ymm9), %ymm11 {%k1}
vpxor	%xmm12, %xmm12, %xmm12
kxnorw	%k0, %k0, %k1
vgatherqpd	64000(%r12,%ymm9), %ymm12 {%k1}
vxorpd	%xmm13, %xmm13, %xmm13
kxnorw	%k0, %k0, %k1
vgatherqpd	96000(%r12,%ymm9), %ymm13 {%k1}
vfmadd213pd	-96(%rax,%rcx,8), %ymm7, %ymm10
vfmadd213pd	-64(%rax,%rcx,8), %ymm7, %ymm11
vfmadd213pd	-32(%rax,%rcx,8), %ymm7, %ymm12
vfmadd213pd	(%rax,%rcx,8), %ymm7, %ymm13
vmovupd	%ymm10, -96(%rax,%rcx,8)
vmovupd	%ymm11, -64(%rax,%rcx,8)
vmovupd	%ymm12, -32(%rax,%rcx,8)
vmovupd	%ymm13, (%rax,%rcx,8)
addq	$16, %rcx
vpaddq	%ymm5, %ymm8, %ymm8
cmpq	%rcx, %r8
jne	LBB0_31
