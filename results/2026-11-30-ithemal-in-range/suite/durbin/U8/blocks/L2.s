vpermpd	$27, (%r14,%r9,8), %ymm1
vpermpd	$27, -32(%r14,%r9,8), %ymm2
vpermpd	$27, -64(%r14,%r9,8), %ymm3
vpermpd	$27, -96(%r14,%r9,8), %ymm4
vfmadd213pd	(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	32(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	64(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	96(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -16048(%rbp,%rdx,8)
vmovupd	%ymm2, -16016(%rbp,%rdx,8)
vmovupd	%ymm3, -15984(%rbp,%rdx,8)
vmovupd	%ymm4, -15952(%rbp,%rdx,8)
movq	%rdx, %r10
movabsq	$2305843009213693935, %r15
xorq	%r15, %r10
vpermpd	$27, -24(%r8,%r10,8), %ymm1
vpermpd	$27, -56(%r8,%r10,8), %ymm2
vpermpd	$27, -88(%r8,%r10,8), %ymm3
vpermpd	$27, -120(%r8,%r10,8), %ymm4
vfmadd213pd	128(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	160(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	192(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	224(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15920(%rbp,%rdx,8)
vmovupd	%ymm2, -15888(%rbp,%rdx,8)
vmovupd	%ymm3, -15856(%rbp,%rdx,8)
vmovupd	%ymm4, -15824(%rbp,%rdx,8)
movq	%rdx, %r10
movabsq	$2305843009213693919, %r15
xorq	%r15, %r10
vpermpd	$27, -24(%r8,%r10,8), %ymm1
vpermpd	$27, -56(%r8,%r10,8), %ymm2
vpermpd	$27, -88(%r8,%r10,8), %ymm3
vpermpd	$27, -120(%r8,%r10,8), %ymm4
vfmadd213pd	256(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	288(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	320(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	352(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15792(%rbp,%rdx,8)
vmovupd	%ymm2, -15760(%rbp,%rdx,8)
vmovupd	%ymm3, -15728(%rbp,%rdx,8)
vmovupd	%ymm4, -15696(%rbp,%rdx,8)
movq	%rdx, %r10
movabsq	$2305843009213693903, %r15
xorq	%r15, %r10
vpermpd	$27, -24(%r8,%r10,8), %ymm1
vpermpd	$27, -56(%r8,%r10,8), %ymm2
vpermpd	$27, -88(%r8,%r10,8), %ymm3
vpermpd	$27, -120(%r8,%r10,8), %ymm4
vfmadd213pd	384(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	416(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	448(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	480(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15664(%rbp,%rdx,8)
vmovupd	%ymm2, -15632(%rbp,%rdx,8)
vmovupd	%ymm3, -15600(%rbp,%rdx,8)
vmovupd	%ymm4, -15568(%rbp,%rdx,8)
movq	%rdx, %r10
xorq	%rax, %r10
vpermpd	$27, -24(%r8,%r10,8), %ymm1
vpermpd	$27, -56(%r8,%r10,8), %ymm2
vpermpd	$27, -88(%r8,%r10,8), %ymm3
vpermpd	$27, -120(%r8,%r10,8), %ymm4
vfmadd213pd	512(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	544(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	576(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	608(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15536(%rbp,%rdx,8)
vmovupd	%ymm2, -15504(%rbp,%rdx,8)
vmovupd	%ymm3, -15472(%rbp,%rdx,8)
vmovupd	%ymm4, -15440(%rbp,%rdx,8)
movq	%rdx, %r10
xorq	%r13, %r10
vpermpd	$27, -24(%r8,%r10,8), %ymm1
vpermpd	$27, -56(%r8,%r10,8), %ymm2
vpermpd	$27, -88(%r8,%r10,8), %ymm3
vpermpd	$27, -120(%r8,%r10,8), %ymm4
vfmadd213pd	640(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	672(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	704(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	736(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15408(%rbp,%rdx,8)
vmovupd	%ymm2, -15376(%rbp,%rdx,8)
vmovupd	%ymm3, -15344(%rbp,%rdx,8)
vmovupd	%ymm4, -15312(%rbp,%rdx,8)
movq	%rdx, %r10
xorq	%rsi, %r10
vpermpd	$27, -24(%r8,%r10,8), %ymm1
vpermpd	$27, -56(%r8,%r10,8), %ymm2
vpermpd	$27, -88(%r8,%r10,8), %ymm3
vpermpd	$27, -120(%r8,%r10,8), %ymm4
vfmadd213pd	768(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	800(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	832(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	864(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15280(%rbp,%rdx,8)
vmovupd	%ymm2, -15248(%rbp,%rdx,8)
vmovupd	%ymm3, -15216(%rbp,%rdx,8)
vmovupd	%ymm4, -15184(%rbp,%rdx,8)
movq	%rdx, %r10
xorq	%rcx, %r10
vpermpd	$27, -24(%r8,%r10,8), %ymm1
vpermpd	$27, -56(%r8,%r10,8), %ymm2
vpermpd	$27, -88(%r8,%r10,8), %ymm3
vpermpd	$27, -120(%r8,%r10,8), %ymm4
vfmadd213pd	896(%r14,%rdx,8), %ymm0, %ymm1
vfmadd213pd	928(%r14,%rdx,8), %ymm0, %ymm2
vfmadd213pd	960(%r14,%rdx,8), %ymm0, %ymm3
vfmadd213pd	992(%r14,%rdx,8), %ymm0, %ymm4
vmovupd	%ymm1, -15152(%rbp,%rdx,8)
vmovupd	%ymm2, -15120(%rbp,%rdx,8)
vmovupd	%ymm3, -15088(%rbp,%rdx,8)
vmovupd	%ymm4, -15056(%rbp,%rdx,8)
subq	$-128, %rdx
addq	$-128, %r9
addq	$-8, %rdi
jne	LBB0_18
