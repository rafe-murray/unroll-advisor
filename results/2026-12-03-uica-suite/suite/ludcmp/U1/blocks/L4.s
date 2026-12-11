vpmullq	%ymm1, %ymm4, %ymm5
vxorpd	%xmm6, %xmm6, %xmm6
kxnorw	%k0, %k0, %k1
vgatherqpd	(%r8,%ymm5), %ymm6 {%k1}
vxorpd	%xmm7, %xmm7, %xmm7
kxnorw	%k0, %k0, %k1
vgatherqpd	64000(%r8,%ymm5), %ymm7 {%k1}
vxorpd	%xmm8, %xmm8, %xmm8
kxnorw	%k0, %k0, %k1
vgatherqpd	128000(%r8,%ymm5), %ymm8 {%k1}
vxorpd	%xmm9, %xmm9, %xmm9
kxnorw	%k0, %k0, %k1
vgatherqpd	192000(%r8,%ymm5), %ymm9 {%k1}
vfmadd213pd	-96(%r11,%rax,8), %ymm3, %ymm6
vfmadd213pd	-64(%r11,%rax,8), %ymm3, %ymm7
vfmadd213pd	-32(%r11,%rax,8), %ymm3, %ymm8
vfmadd213pd	(%r11,%rax,8), %ymm3, %ymm9
vmovupd	%ymm6, -96(%r11,%rax,8)
vmovupd	%ymm7, -64(%r11,%rax,8)
vmovupd	%ymm8, -32(%r11,%rax,8)
vmovupd	%ymm9, (%r11,%rax,8)
addq	$16, %rax
vpaddq	%ymm2, %ymm4, %ymm4
cmpq	$2000, %rax
jne	LBB0_28
