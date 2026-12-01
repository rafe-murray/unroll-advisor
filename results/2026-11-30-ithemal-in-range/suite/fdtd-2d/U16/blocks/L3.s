vmovupd	-992(%r9,%r11,8), %ymm4
vmovupd	-960(%r9,%r11,8), %ymm5
vsubpd	-10592(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10560(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-992(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-960(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -992(%r10,%r11,8)
vmovupd	%ymm5, -960(%r10,%r11,8)
vmovupd	-928(%r9,%r11,8), %ymm4
vmovupd	-896(%r9,%r11,8), %ymm5
vsubpd	-10528(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10496(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-928(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-896(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -928(%r10,%r11,8)
vmovupd	%ymm5, -896(%r10,%r11,8)
vmovupd	-864(%r9,%r11,8), %ymm4
vmovupd	-832(%r9,%r11,8), %ymm5
vsubpd	-10464(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10432(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-864(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-832(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -864(%r10,%r11,8)
vmovupd	%ymm5, -832(%r10,%r11,8)
vmovupd	-800(%r9,%r11,8), %ymm4
vmovupd	-768(%r9,%r11,8), %ymm5
vsubpd	-10400(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10368(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-800(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-768(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -800(%r10,%r11,8)
vmovupd	%ymm5, -768(%r10,%r11,8)
vmovupd	-736(%r9,%r11,8), %ymm4
vmovupd	-704(%r9,%r11,8), %ymm5
vsubpd	-10336(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10304(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-736(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-704(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -736(%r10,%r11,8)
vmovupd	%ymm5, -704(%r10,%r11,8)
vmovupd	-672(%r9,%r11,8), %ymm4
vmovupd	-640(%r9,%r11,8), %ymm5
vsubpd	-10272(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10240(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-672(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-640(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -672(%r10,%r11,8)
vmovupd	%ymm5, -640(%r10,%r11,8)
cmpq	$1152, %r11
je	LBB0_22
vmovupd	-608(%r9,%r11,8), %ymm4
vmovupd	-576(%r9,%r11,8), %ymm5
vsubpd	-10208(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10176(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-608(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-576(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -608(%r10,%r11,8)
vmovupd	%ymm5, -576(%r10,%r11,8)
vmovupd	-544(%r9,%r11,8), %ymm4
vmovupd	-512(%r9,%r11,8), %ymm5
vsubpd	-10144(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10112(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-544(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-512(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -544(%r10,%r11,8)
vmovupd	%ymm5, -512(%r10,%r11,8)
vmovupd	-480(%r9,%r11,8), %ymm4
vmovupd	-448(%r9,%r11,8), %ymm5
vsubpd	-10080(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-10048(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-480(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-448(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -480(%r10,%r11,8)
vmovupd	%ymm5, -448(%r10,%r11,8)
vmovupd	-416(%r9,%r11,8), %ymm4
vmovupd	-384(%r9,%r11,8), %ymm5
vsubpd	-10016(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-9984(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-416(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-384(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -416(%r10,%r11,8)
vmovupd	%ymm5, -384(%r10,%r11,8)
vmovupd	-352(%r9,%r11,8), %ymm4
vmovupd	-320(%r9,%r11,8), %ymm5
vsubpd	-9952(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-9920(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-352(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-320(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -352(%r10,%r11,8)
vmovupd	%ymm5, -320(%r10,%r11,8)
vmovupd	-288(%r9,%r11,8), %ymm4
vmovupd	-256(%r9,%r11,8), %ymm5
vsubpd	-9888(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-9856(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-288(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-256(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -288(%r10,%r11,8)
vmovupd	%ymm5, -256(%r10,%r11,8)
vmovupd	-224(%r9,%r11,8), %ymm4
vmovupd	-192(%r9,%r11,8), %ymm5
vsubpd	-9824(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-9792(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-224(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-192(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -224(%r10,%r11,8)
vmovupd	%ymm5, -192(%r10,%r11,8)
vmovupd	-160(%r9,%r11,8), %ymm4
vmovupd	-128(%r9,%r11,8), %ymm5
vsubpd	-9760(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-9728(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-160(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-128(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -160(%r10,%r11,8)
vmovupd	%ymm5, -128(%r10,%r11,8)
vmovupd	-96(%r9,%r11,8), %ymm4
vmovupd	-64(%r9,%r11,8), %ymm5
vsubpd	-9696(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-9664(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-96(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	-64(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -96(%r10,%r11,8)
vmovupd	%ymm5, -64(%r10,%r11,8)
vmovupd	-32(%r9,%r11,8), %ymm4
vmovupd	(%r9,%r11,8), %ymm5
vsubpd	-9632(%r9,%r11,8), %ymm4, %ymm4
vsubpd	-9600(%r9,%r11,8), %ymm5, %ymm5
vfmadd213pd	-32(%r10,%r11,8), %ymm1, %ymm4
vfmadd213pd	(%r10,%r11,8), %ymm1, %ymm5
vmovupd	%ymm4, -32(%r10,%r11,8)
vmovupd	%ymm5, (%r10,%r11,8)
subq	$-128, %r11
jmp	LBB0_14
