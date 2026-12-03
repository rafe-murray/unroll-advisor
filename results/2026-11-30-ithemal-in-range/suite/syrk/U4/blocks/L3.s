vpmullq	%ymm3, %ymm8, %ymm9
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vpxor	%xmm11, %xmm11, %xmm11
kxnorw	%k0, %k0, %k3
vgatherqpd	(%rdi,%ymm9), %ymm10 {%k1}
vpxor	%xmm12, %xmm12, %xmm12
vgatherqpd	32000(%rdi,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	64000(%rdi,%ymm9), %ymm12 {%k3}
vpxor	%xmm13, %xmm13, %xmm13
vgatherqpd	96000(%rdi,%ymm9), %ymm13 {%k1}
vfmadd213pd	-480(%rax,%r15,8), %ymm7, %ymm10
vfmadd213pd	-448(%rax,%r15,8), %ymm7, %ymm11
vfmadd213pd	-416(%rax,%r15,8), %ymm7, %ymm12
vfmadd213pd	-384(%rax,%r15,8), %ymm7, %ymm13
vmovupd	%ymm10, -480(%rax,%r15,8)
vmovupd	%ymm11, -448(%rax,%r15,8)
vmovupd	%ymm12, -416(%rax,%r15,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -384(%rax,%r15,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	128000(%rdi,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	160000(%rdi,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	192000(%rdi,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	224000(%rdi,%ymm9), %ymm13 {%k1}
vfmadd213pd	-352(%rax,%r15,8), %ymm7, %ymm10
vfmadd213pd	-320(%rax,%r15,8), %ymm7, %ymm11
vfmadd213pd	-288(%rax,%r15,8), %ymm7, %ymm12
vfmadd213pd	-256(%rax,%r15,8), %ymm7, %ymm13
vmovupd	%ymm10, -352(%rax,%r15,8)
vmovupd	%ymm11, -320(%rax,%r15,8)
vmovupd	%ymm12, -288(%rax,%r15,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -256(%rax,%r15,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	256000(%rdi,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	288000(%rdi,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	320000(%rdi,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	352000(%rdi,%ymm9), %ymm13 {%k1}
vfmadd213pd	-224(%rax,%r15,8), %ymm7, %ymm10
vfmadd213pd	-192(%rax,%r15,8), %ymm7, %ymm11
vfmadd213pd	-160(%rax,%r15,8), %ymm7, %ymm12
vfmadd213pd	-128(%rax,%r15,8), %ymm7, %ymm13
vmovupd	%ymm10, -224(%rax,%r15,8)
vmovupd	%ymm11, -192(%rax,%r15,8)
vmovupd	%ymm12, -160(%rax,%r15,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -128(%rax,%r15,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	384000(%rdi,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	416000(%rdi,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	448000(%rdi,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	480000(%rdi,%ymm9), %ymm13 {%k1}
vfmadd213pd	-96(%rax,%r15,8), %ymm7, %ymm10
vfmadd213pd	-64(%rax,%r15,8), %ymm7, %ymm11
vfmadd213pd	-32(%rax,%r15,8), %ymm7, %ymm12
vfmadd213pd	(%rax,%r15,8), %ymm7, %ymm13
vmovupd	%ymm10, -96(%rax,%r15,8)
vmovupd	%ymm11, -64(%rax,%r15,8)
vmovupd	%ymm12, -32(%rax,%r15,8)
vmovupd	%ymm13, (%rax,%r15,8)
addq	$64, %r15
vpaddq	%ymm5, %ymm8, %ymm8
addq	$-4, %r12
jne	LBB0_35
