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
vfmadd213pd	-2016(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1984(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1952(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1920(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -2016(%r11,%r14,8)
vmovupd	%ymm7, -1984(%r11,%r14,8)
vmovupd	%ymm8, -1952(%r11,%r14,8)
vmovupd	%ymm9, -1920(%r11,%r14,8)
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
vfmadd213pd	-1888(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1856(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1824(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1792(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -1888(%r11,%r14,8)
vmovupd	%ymm7, -1856(%r11,%r14,8)
vmovupd	%ymm8, -1824(%r11,%r14,8)
vmovupd	%ymm9, -1792(%r11,%r14,8)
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
vfmadd213pd	-1760(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1728(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1696(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1664(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -1760(%r11,%r14,8)
vmovupd	%ymm7, -1728(%r11,%r14,8)
vmovupd	%ymm8, -1696(%r11,%r14,8)
vmovupd	%ymm9, -1664(%r11,%r14,8)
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
vfmadd213pd	-1632(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1600(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1568(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1536(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -1632(%r11,%r14,8)
vmovupd	%ymm7, -1600(%r11,%r14,8)
vmovupd	%ymm8, -1568(%r11,%r14,8)
vmovupd	%ymm9, -1536(%r11,%r14,8)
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
vfmadd213pd	-1504(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1472(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1440(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1408(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -1504(%r11,%r14,8)
vmovupd	%ymm7, -1472(%r11,%r14,8)
vmovupd	%ymm8, -1440(%r11,%r14,8)
vmovupd	%ymm9, -1408(%r11,%r14,8)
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
vfmadd213pd	-1376(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1344(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1312(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1280(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -1376(%r11,%r14,8)
vmovupd	%ymm7, -1344(%r11,%r14,8)
vmovupd	%ymm8, -1312(%r11,%r14,8)
vmovupd	%ymm9, -1280(%r11,%r14,8)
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
vfmadd213pd	-1248(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1216(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1184(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1152(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -1248(%r11,%r14,8)
vmovupd	%ymm7, -1216(%r11,%r14,8)
vmovupd	%ymm8, -1184(%r11,%r14,8)
vmovupd	%ymm9, -1152(%r11,%r14,8)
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
vfmadd213pd	-1120(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-1088(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-1056(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-1024(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -1120(%r11,%r14,8)
vmovupd	%ymm7, -1088(%r11,%r14,8)
vmovupd	%ymm8, -1056(%r11,%r14,8)
vmovupd	%ymm9, -1024(%r11,%r14,8)
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	2048000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	2112000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	2176000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	2240000(%r8,%ymm5), %ymm9 {%k1}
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
vgatherqpd	2304000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	2368000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	2432000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	2496000(%r8,%ymm5), %ymm9 {%k1}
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
vgatherqpd	2560000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	2624000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	2688000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	2752000(%r8,%ymm5), %ymm9 {%k1}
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
vgatherqpd	2816000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	2880000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	2944000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	3008000(%r8,%ymm5), %ymm9 {%k1}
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
vgatherqpd	3072000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	3136000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	3200000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	3264000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-480(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-448(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-416(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	-384(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -480(%r11,%r14,8)
vmovupd	%ymm7, -448(%r11,%r14,8)
vmovupd	%ymm8, -416(%r11,%r14,8)
vmovupd	%ymm9, -384(%r11,%r14,8)
cmpq	$1792, %r14
je	LBB0_33
kxnorw	%k0, %k0, %k1
vxorpd	%xmm6, %xmm6, %xmm6
vgatherqpd	3328000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	3392000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	3456000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	3520000(%r8,%ymm5), %ymm9 {%k1}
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
vgatherqpd	3584000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	3648000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	3712000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	3776000(%r8,%ymm5), %ymm9 {%k1}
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
vgatherqpd	3840000(%r8,%ymm5), %ymm6 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm7, %xmm7, %xmm7
vgatherqpd	3904000(%r8,%ymm5), %ymm7 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm8, %xmm8, %xmm8
vgatherqpd	3968000(%r8,%ymm5), %ymm8 {%k1}
kxnorw	%k0, %k0, %k1
vxorpd	%xmm9, %xmm9, %xmm9
vgatherqpd	4032000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-96(%r11,%r14,8), %ymm3, %ymm6
vfmadd213pd	-64(%r11,%r14,8), %ymm3, %ymm7
vfmadd213pd	-32(%r11,%r14,8), %ymm3, %ymm8
vfmadd213pd	(%r11,%r14,8), %ymm3, %ymm9
vmovupd	%ymm6, -96(%r11,%r14,8)
vmovupd	%ymm7, -64(%r11,%r14,8)
vmovupd	%ymm8, -32(%r11,%r14,8)
vmovupd	%ymm9, (%r11,%r14,8)
addq	$256, %r14
vpaddq	%ymm2, %ymm4, %ymm4
jmp	LBB0_40
