vmovupd	-992(%r11,%rcx,8), %ymm4
vmovupd	-960(%r11,%rcx,8), %ymm5
vmovupd	-928(%r11,%rcx,8), %ymm6
vmovupd	-896(%r11,%rcx,8), %ymm7
vsubpd	-1000(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-968(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-936(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-904(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-992(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-960(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-928(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-896(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -992(%rax,%rcx,8)
vmovupd	%ymm5, -960(%rax,%rcx,8)
vmovupd	%ymm6, -928(%rax,%rcx,8)
vmovupd	%ymm7, -896(%rax,%rcx,8)
vmovupd	-864(%r11,%rcx,8), %ymm4
vmovupd	-832(%r11,%rcx,8), %ymm5
vmovupd	-800(%r11,%rcx,8), %ymm6
vmovupd	-768(%r11,%rcx,8), %ymm7
vsubpd	-872(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-840(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-808(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-776(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-864(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-832(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-800(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-768(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -864(%rax,%rcx,8)
vmovupd	%ymm5, -832(%rax,%rcx,8)
vmovupd	%ymm6, -800(%rax,%rcx,8)
vmovupd	%ymm7, -768(%rax,%rcx,8)
cmpq	$1152, %rcx
je	LBB0_26
vmovupd	-736(%r11,%rcx,8), %ymm4
vmovupd	-704(%r11,%rcx,8), %ymm5
vmovupd	-672(%r11,%rcx,8), %ymm6
vmovupd	-640(%r11,%rcx,8), %ymm7
vsubpd	-744(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-712(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-680(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-648(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-736(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-704(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-672(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-640(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -736(%rax,%rcx,8)
vmovupd	%ymm5, -704(%rax,%rcx,8)
vmovupd	%ymm6, -672(%rax,%rcx,8)
vmovupd	%ymm7, -640(%rax,%rcx,8)
vmovupd	-608(%r11,%rcx,8), %ymm4
vmovupd	-576(%r11,%rcx,8), %ymm5
vmovupd	-544(%r11,%rcx,8), %ymm6
vmovupd	-512(%r11,%rcx,8), %ymm7
vsubpd	-616(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-584(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-552(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-520(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-608(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-576(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-544(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-512(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -608(%rax,%rcx,8)
vmovupd	%ymm5, -576(%rax,%rcx,8)
vmovupd	%ymm6, -544(%rax,%rcx,8)
vmovupd	%ymm7, -512(%rax,%rcx,8)
vmovupd	-480(%r11,%rcx,8), %ymm4
vmovupd	-448(%r11,%rcx,8), %ymm5
vmovupd	-416(%r11,%rcx,8), %ymm6
vmovupd	-384(%r11,%rcx,8), %ymm7
vsubpd	-488(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-456(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-424(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-392(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-480(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-448(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-416(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-384(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -480(%rax,%rcx,8)
vmovupd	%ymm5, -448(%rax,%rcx,8)
vmovupd	%ymm6, -416(%rax,%rcx,8)
vmovupd	%ymm7, -384(%rax,%rcx,8)
vmovupd	-352(%r11,%rcx,8), %ymm4
vmovupd	-320(%r11,%rcx,8), %ymm5
vmovupd	-288(%r11,%rcx,8), %ymm6
vmovupd	-256(%r11,%rcx,8), %ymm7
vsubpd	-360(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-328(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-296(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-264(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-352(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-320(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-288(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-256(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -352(%rax,%rcx,8)
vmovupd	%ymm5, -320(%rax,%rcx,8)
vmovupd	%ymm6, -288(%rax,%rcx,8)
vmovupd	%ymm7, -256(%rax,%rcx,8)
vmovupd	-224(%r11,%rcx,8), %ymm4
vmovupd	-192(%r11,%rcx,8), %ymm5
vmovupd	-160(%r11,%rcx,8), %ymm6
vmovupd	-128(%r11,%rcx,8), %ymm7
vsubpd	-232(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-200(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-168(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-136(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-224(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-192(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-160(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-128(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -224(%rax,%rcx,8)
vmovupd	%ymm5, -192(%rax,%rcx,8)
vmovupd	%ymm6, -160(%rax,%rcx,8)
vmovupd	%ymm7, -128(%rax,%rcx,8)
vmovupd	-96(%r11,%rcx,8), %ymm4
vmovupd	-64(%r11,%rcx,8), %ymm5
vmovupd	-32(%r11,%rcx,8), %ymm6
vmovupd	(%r11,%rcx,8), %ymm7
vsubpd	-104(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-72(%r11,%rcx,8), %ymm5, %ymm5
vsubpd	-40(%r11,%rcx,8), %ymm6, %ymm6
vsubpd	-8(%r11,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-96(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-64(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-32(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -96(%rax,%rcx,8)
vmovupd	%ymm5, -64(%rax,%rcx,8)
vmovupd	%ymm6, -32(%rax,%rcx,8)
vmovupd	%ymm7, (%rax,%rcx,8)
subq	$-128, %rcx
jmp	LBB0_24
