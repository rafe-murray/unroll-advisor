vpermpd	$27, (%r14,%r10,8), %ymm1
vpermpd	$27, -32(%r14,%r10,8), %ymm2
vpermpd	$27, -64(%r14,%r10,8), %ymm3
vpermpd	$27, -96(%r14,%r10,8), %ymm4
vfmadd213pd	(%r14,%rsi,8), %ymm0, %ymm1
vfmadd213pd	32(%r14,%rsi,8), %ymm0, %ymm2
vfmadd213pd	64(%r14,%rsi,8), %ymm0, %ymm3
vfmadd213pd	96(%r14,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -16048(%rbp,%rsi,8)
vmovupd	%ymm2, -16016(%rbp,%rsi,8)
vmovupd	%ymm3, -15984(%rbp,%rsi,8)
vmovupd	%ymm4, -15952(%rbp,%rsi,8)
movq	%rsi, %r11
xorq	%rdi, %r11
vpermpd	$27, -24(%r9,%r11,8), %ymm1
vpermpd	$27, -56(%r9,%r11,8), %ymm2
vpermpd	$27, -88(%r9,%r11,8), %ymm3
vpermpd	$27, -120(%r9,%r11,8), %ymm4
vfmadd213pd	128(%r14,%rsi,8), %ymm0, %ymm1
vfmadd213pd	160(%r14,%rsi,8), %ymm0, %ymm2
vfmadd213pd	192(%r14,%rsi,8), %ymm0, %ymm3
vfmadd213pd	224(%r14,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -15920(%rbp,%rsi,8)
vmovupd	%ymm2, -15888(%rbp,%rsi,8)
vmovupd	%ymm3, -15856(%rbp,%rsi,8)
vmovupd	%ymm4, -15824(%rbp,%rsi,8)
movq	%rsi, %r11
xorq	%rdx, %r11
vpermpd	$27, -24(%r9,%r11,8), %ymm1
vpermpd	$27, -56(%r9,%r11,8), %ymm2
vpermpd	$27, -88(%r9,%r11,8), %ymm3
vpermpd	$27, -120(%r9,%r11,8), %ymm4
vfmadd213pd	256(%r14,%rsi,8), %ymm0, %ymm1
vfmadd213pd	288(%r14,%rsi,8), %ymm0, %ymm2
vfmadd213pd	320(%r14,%rsi,8), %ymm0, %ymm3
vfmadd213pd	352(%r14,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -15792(%rbp,%rsi,8)
vmovupd	%ymm2, -15760(%rbp,%rsi,8)
vmovupd	%ymm3, -15728(%rbp,%rsi,8)
vmovupd	%ymm4, -15696(%rbp,%rsi,8)
movq	%rsi, %r11
xorq	%rax, %r11
vpermpd	$27, -24(%r9,%r11,8), %ymm1
vpermpd	$27, -56(%r9,%r11,8), %ymm2
vpermpd	$27, -88(%r9,%r11,8), %ymm3
vpermpd	$27, -120(%r9,%r11,8), %ymm4
vfmadd213pd	384(%r14,%rsi,8), %ymm0, %ymm1
vfmadd213pd	416(%r14,%rsi,8), %ymm0, %ymm2
vfmadd213pd	448(%r14,%rsi,8), %ymm0, %ymm3
vfmadd213pd	480(%r14,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -15664(%rbp,%rsi,8)
vmovupd	%ymm2, -15632(%rbp,%rsi,8)
vmovupd	%ymm3, -15600(%rbp,%rsi,8)
vmovupd	%ymm4, -15568(%rbp,%rsi,8)
addq	$64, %rsi
addq	$-64, %r10
addq	$-4, %r8
jne	LBB0_18
