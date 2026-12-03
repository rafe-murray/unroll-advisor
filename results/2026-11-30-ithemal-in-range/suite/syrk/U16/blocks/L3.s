vpmullq	%ymm3, %ymm8, %ymm9
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vpxor	%xmm11, %xmm11, %xmm11
kxnorw	%k0, %k0, %k3
vgatherqpd	(%r15,%ymm9), %ymm10 {%k1}
vpxor	%xmm12, %xmm12, %xmm12
vgatherqpd	32000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	64000(%r15,%ymm9), %ymm12 {%k3}
vpxor	%xmm13, %xmm13, %xmm13
vgatherqpd	96000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-2016(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1984(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1952(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1920(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -2016(%rax,%r14,8)
vmovupd	%ymm11, -1984(%rax,%r14,8)
vmovupd	%ymm12, -1952(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1920(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	128000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	160000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	192000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	224000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-1888(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1856(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1824(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1792(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -1888(%rax,%r14,8)
vmovupd	%ymm11, -1856(%rax,%r14,8)
vmovupd	%ymm12, -1824(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1792(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	256000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	288000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	320000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	352000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-1760(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1728(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1696(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1664(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -1760(%rax,%r14,8)
vmovupd	%ymm11, -1728(%rax,%r14,8)
vmovupd	%ymm12, -1696(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1664(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	384000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	416000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	448000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	480000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-1632(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1600(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1568(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1536(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -1632(%rax,%r14,8)
vmovupd	%ymm11, -1600(%rax,%r14,8)
vmovupd	%ymm12, -1568(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1536(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	512000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	544000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	576000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	608000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-1504(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1472(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1440(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1408(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -1504(%rax,%r14,8)
vmovupd	%ymm11, -1472(%rax,%r14,8)
vmovupd	%ymm12, -1440(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1408(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	640000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	672000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	704000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	736000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-1376(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1344(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1312(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1280(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -1376(%rax,%r14,8)
vmovupd	%ymm11, -1344(%rax,%r14,8)
vmovupd	%ymm12, -1312(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1280(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	768000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	800000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	832000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	864000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-1248(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1216(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1184(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1152(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -1248(%rax,%r14,8)
vmovupd	%ymm11, -1216(%rax,%r14,8)
vmovupd	%ymm12, -1184(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1152(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	896000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	928000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	960000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	992000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-1120(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-1088(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-1056(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-1024(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -1120(%rax,%r14,8)
vmovupd	%ymm11, -1088(%rax,%r14,8)
vmovupd	%ymm12, -1056(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -1024(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1024000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1056000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1088000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	1120000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-992(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-960(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-928(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-896(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -992(%rax,%r14,8)
vmovupd	%ymm11, -960(%rax,%r14,8)
vmovupd	%ymm12, -928(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -896(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1152000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1184000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1216000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	1248000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-864(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-832(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-800(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-768(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -864(%rax,%r14,8)
vmovupd	%ymm11, -832(%rax,%r14,8)
vmovupd	%ymm12, -800(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -768(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1280000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1312000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1344000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	1376000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-736(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-704(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-672(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-640(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -736(%rax,%r14,8)
vmovupd	%ymm11, -704(%rax,%r14,8)
vmovupd	%ymm12, -672(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -640(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1408000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1440000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1472000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	1504000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-608(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-576(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-544(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-512(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -608(%rax,%r14,8)
vmovupd	%ymm11, -576(%rax,%r14,8)
vmovupd	%ymm12, -544(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -512(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1536000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1568000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1600000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	1632000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-480(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-448(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-416(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-384(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -480(%rax,%r14,8)
vmovupd	%ymm11, -448(%rax,%r14,8)
vmovupd	%ymm12, -416(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -384(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1664000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1696000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1728000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	1760000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-352(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-320(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-288(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-256(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -352(%rax,%r14,8)
vmovupd	%ymm11, -320(%rax,%r14,8)
vmovupd	%ymm12, -288(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -256(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1792000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1824000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1856000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	1888000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-224(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-192(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-160(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	-128(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -224(%rax,%r14,8)
vmovupd	%ymm11, -192(%rax,%r14,8)
vmovupd	%ymm12, -160(%rax,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm10, %xmm10, %xmm10
kxnorw	%k0, %k0, %k2
vxorpd	%xmm11, %xmm11, %xmm11
vmovupd	%ymm13, -128(%rax,%r14,8)
kxnorw	%k0, %k0, %k3
vgatherqpd	1920000(%r15,%ymm9), %ymm10 {%k1}
vxorpd	%xmm12, %xmm12, %xmm12
vgatherqpd	1952000(%r15,%ymm9), %ymm11 {%k2}
kxnorw	%k0, %k0, %k1
vgatherqpd	1984000(%r15,%ymm9), %ymm12 {%k3}
vxorpd	%xmm13, %xmm13, %xmm13
vgatherqpd	2016000(%r15,%ymm9), %ymm13 {%k1}
vfmadd213pd	-96(%rax,%r14,8), %ymm7, %ymm10
vfmadd213pd	-64(%rax,%r14,8), %ymm7, %ymm11
vfmadd213pd	-32(%rax,%r14,8), %ymm7, %ymm12
vfmadd213pd	(%rax,%r14,8), %ymm7, %ymm13
vmovupd	%ymm10, -96(%rax,%r14,8)
vmovupd	%ymm11, -64(%rax,%r14,8)
vmovupd	%ymm12, -32(%rax,%r14,8)
vmovupd	%ymm13, (%rax,%r14,8)
addq	$256, %r14
vpaddq	%ymm5, %ymm8, %ymm8
addq	$-16, %rdi
jne	LBB0_36
