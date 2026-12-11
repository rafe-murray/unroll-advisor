vpmullq	%ymm1, %ymm4, %ymm5
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	64000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	128000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	192000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-992(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-960(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-928(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-896(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -992(%r11,%r14,8)
vmovupd	%ymm7, -960(%r11,%r14,8)
vmovupd	%ymm8, -928(%r11,%r14,8)
vmovupd	%ymm9, -896(%r11,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	256000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	320000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	384000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	448000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-864(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-832(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-800(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-768(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -864(%r11,%r14,8)
vmovupd	%ymm7, -832(%r11,%r14,8)
vmovupd	%ymm8, -800(%r11,%r14,8)
vmovupd	%ymm9, -768(%r11,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	512000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	576000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	640000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	704000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-736(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-704(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-672(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-640(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -736(%r11,%r14,8)
vmovupd	%ymm7, -704(%r11,%r14,8)
vmovupd	%ymm8, -672(%r11,%r14,8)
vmovupd	%ymm9, -640(%r11,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	768000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	832000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	896000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	960000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-608(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-576(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-544(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-512(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -608(%r11,%r14,8)
vmovupd	%ymm7, -576(%r11,%r14,8)
vmovupd	%ymm8, -544(%r11,%r14,8)
vmovupd	%ymm9, -512(%r11,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	1024000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	1088000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	1152000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	1216000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-480(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-448(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-416(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-384(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -480(%r11,%r14,8)
vmovupd	%ymm7, -448(%r11,%r14,8)
vmovupd	%ymm8, -416(%r11,%r14,8)
vmovupd	%ymm9, -384(%r11,%r14,8)
cmpq	$1920, %r14
je	LBB0_33
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	1280000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	1344000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	1408000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	1472000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-352(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-320(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-288(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-256(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -352(%r11,%r14,8)
vmovupd	%ymm7, -320(%r11,%r14,8)
vmovupd	%ymm8, -288(%r11,%r14,8)
vmovupd	%ymm9, -256(%r11,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	1536000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	1600000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	1664000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	1728000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-224(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-192(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-160(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-128(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -224(%r11,%r14,8)
vmovupd	%ymm7, -192(%r11,%r14,8)
vmovupd	%ymm8, -160(%r11,%r14,8)
vmovupd	%ymm9, -128(%r11,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	1792000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	1856000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	1920000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	1984000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-96(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-64(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-32(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -96(%r11,%r14,8)
vmovupd	%ymm7, -64(%r11,%r14,8)
vmovupd	%ymm8, -32(%r11,%r14,8)
vmovupd	%ymm9, (%r11,%r14,8)
subq	$-128, %r14
vpaddq	%ymm2, %ymm4, %ymm4
jmp	LBB0_40
