vpermpd	$27, (%r14,%rdi,8), %ymm1
vpermpd	$27, -32(%r14,%rdi,8), %ymm2
vpermpd	$27, -64(%r14,%rdi,8), %ymm3
vpermpd	$27, -96(%r14,%rdi,8), %ymm4
vfmadd213pd	(%r14,%rcx,8), %ymm0, %ymm1
vfmadd213pd	32(%r14,%rcx,8), %ymm0, %ymm2
vfmadd213pd	64(%r14,%rcx,8), %ymm0, %ymm3
vfmadd213pd	96(%r14,%rcx,8), %ymm0, %ymm4
vmovupd	%ymm1, -16048(%rbp,%rcx,8)
vmovupd	%ymm2, -16016(%rbp,%rcx,8)
vmovupd	%ymm3, -15984(%rbp,%rcx,8)
vmovupd	%ymm4, -15952(%rbp,%rcx,8)
movq	%rcx, %r8
xorq	%r11, %r8
vpermpd	$27, -24(%rax,%r8,8), %ymm1
vpermpd	$27, -56(%rax,%r8,8), %ymm2
vpermpd	$27, -88(%rax,%r8,8), %ymm3
vpermpd	$27, -120(%rax,%r8,8), %ymm4
vfmadd213pd	128(%r14,%rcx,8), %ymm0, %ymm1
vfmadd213pd	160(%r14,%rcx,8), %ymm0, %ymm2
vfmadd213pd	192(%r14,%rcx,8), %ymm0, %ymm3
vfmadd213pd	224(%r14,%rcx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15920(%rbp,%rcx,8)
vmovupd	%ymm2, -15888(%rbp,%rcx,8)
vmovupd	%ymm3, -15856(%rbp,%rcx,8)
vmovupd	%ymm4, -15824(%rbp,%rcx,8)
addq	$32, %rcx
addq	$-32, %rdi
addq	$-2, %rsi
jne	LBB0_17
