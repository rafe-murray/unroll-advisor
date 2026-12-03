vpmullq	%ymm7, %ymm12, %ymm13
kxnorw	%k0, %k0, %k1
vpxor	%xmm14, %xmm14, %xmm14
vgatherqpd	(%r14,%ymm13), %ymm14 {%k1}
kxnorw	%k0, %k0, %k1
vpxor	%xmm15, %xmm15, %xmm15
vgatherqpd	(%r9,%ymm13), %ymm15 {%k1}
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm11, %ymm14, %ymm14
vfmadd231pd	%ymm15, %ymm10, %ymm14
vaddpd	(%r10,%rcx,8), %ymm14, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, (%r10,%rcx,8)
vgatherqpd	32000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	32000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	32(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 32(%r10,%rcx,8)
vgatherqpd	64000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	64000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	64(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 64(%r10,%rcx,8)
vgatherqpd	96000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	96000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	96(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 96(%r10,%rcx,8)
vgatherqpd	128000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	128000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	128(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 128(%r10,%rcx,8)
vgatherqpd	160000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	160000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	160(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 160(%r10,%rcx,8)
vgatherqpd	192000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	192000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	192(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 192(%r10,%rcx,8)
vgatherqpd	224000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	224000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	224(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 224(%r10,%rcx,8)
vgatherqpd	256000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	256000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	256(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 256(%r10,%rcx,8)
vgatherqpd	288000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	288000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	288(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 288(%r10,%rcx,8)
vgatherqpd	320000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	320000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	320(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 320(%r10,%rcx,8)
vgatherqpd	352000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	352000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	352(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 352(%r10,%rcx,8)
vgatherqpd	384000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	384000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	384(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 384(%r10,%rcx,8)
vgatherqpd	416000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	416000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	416(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 416(%r10,%rcx,8)
vgatherqpd	448000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	448000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm14
vmulpd	%ymm8, %ymm15, %ymm15
vmulpd	%ymm11, %ymm15, %ymm15
vfmadd231pd	%ymm14, %ymm10, %ymm15
vaddpd	448(%r10,%rcx,8), %ymm15, %ymm14
kxnorw	%k0, %k0, %k1
vxorpd	%xmm15, %xmm15, %xmm15
vmovupd	%ymm14, 448(%r10,%rcx,8)
vgatherqpd	480000(%r14,%ymm13), %ymm15 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm14, %xmm14, %xmm14
vgatherqpd	480000(%r9,%ymm13), %ymm14 {%k1}
vmulpd	%ymm8, %ymm14, %ymm13
vmulpd	%ymm8, %ymm15, %ymm14
vmulpd	%ymm11, %ymm14, %ymm14
vfmadd231pd	%ymm13, %ymm10, %ymm14
vaddpd	480(%r10,%rcx,8), %ymm14, %ymm13
vmovupd	%ymm13, 480(%r10,%rcx,8)
addq	$64, %rcx
vpaddq	%ymm17, %ymm12, %ymm12
addq	$-16, %rdx
jne	LBB0_38
