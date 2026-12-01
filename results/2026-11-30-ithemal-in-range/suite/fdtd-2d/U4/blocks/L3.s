vmovupd	-224(%r11,%rcx,8), %ymm4
vmovupd	-192(%r11,%rcx,8), %ymm5
vsubpd	-9824(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-9792(%r11,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-224(%rbx,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-192(%rbx,%rcx,8), %ymm1, %ymm5
vmovupd	%ymm4, -224(%rbx,%rcx,8)
vmovupd	%ymm5, -192(%rbx,%rcx,8)
vmovupd	-160(%r11,%rcx,8), %ymm4
vmovupd	-128(%r11,%rcx,8), %ymm5
vsubpd	-9760(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-9728(%r11,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-160(%rbx,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-128(%rbx,%rcx,8), %ymm1, %ymm5
vmovupd	%ymm4, -160(%rbx,%rcx,8)
vmovupd	%ymm5, -128(%rbx,%rcx,8)
cmpq	$1184, %rcx
je	LBB0_20
vmovupd	-96(%r11,%rcx,8), %ymm4
vmovupd	-64(%r11,%rcx,8), %ymm5
vsubpd	-9696(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-9664(%r11,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-96(%rbx,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-64(%rbx,%rcx,8), %ymm1, %ymm5
vmovupd	%ymm4, -96(%rbx,%rcx,8)
vmovupd	%ymm5, -64(%rbx,%rcx,8)
vmovupd	-32(%r11,%rcx,8), %ymm4
vmovupd	(%r11,%rcx,8), %ymm5
vsubpd	-9632(%r11,%rcx,8), %ymm4, %ymm4
vsubpd	-9600(%r11,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-32(%rbx,%rcx,8), %ymm1, %ymm4
vfmadd213pd	(%rbx,%rcx,8), %ymm1, %ymm5
vmovupd	%ymm4, -32(%rbx,%rcx,8)
vmovupd	%ymm5, (%rbx,%rcx,8)
addq	$32, %rcx
jmp	LBB0_16
