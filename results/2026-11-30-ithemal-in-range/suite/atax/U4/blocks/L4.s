vmovupd	-480(%rcx,%rsi,8), %ymm1
vmovupd	-448(%rcx,%rsi,8), %ymm2
vmovupd	-416(%rcx,%rsi,8), %ymm3
vmovupd	-384(%rcx,%rsi,8), %ymm4
vfmadd213pd	-480(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-448(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-416(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-384(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -480(%r15,%rsi,8)
vmovupd	%ymm2, -448(%r15,%rsi,8)
vmovupd	%ymm3, -416(%r15,%rsi,8)
vmovupd	%ymm4, -384(%r15,%rsi,8)
vmovupd	-352(%rcx,%rsi,8), %ymm1
vmovupd	-320(%rcx,%rsi,8), %ymm2
vmovupd	-288(%rcx,%rsi,8), %ymm3
vmovupd	-256(%rcx,%rsi,8), %ymm4
vfmadd213pd	-352(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-320(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-288(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-256(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -352(%r15,%rsi,8)
vmovupd	%ymm2, -320(%r15,%rsi,8)
vmovupd	%ymm3, -288(%r15,%rsi,8)
vmovupd	%ymm4, -256(%r15,%rsi,8)
vmovupd	-224(%rcx,%rsi,8), %ymm1
vmovupd	-192(%rcx,%rsi,8), %ymm2
vmovupd	-160(%rcx,%rsi,8), %ymm3
vmovupd	-128(%rcx,%rsi,8), %ymm4
vfmadd213pd	-224(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-192(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-160(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-128(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -224(%r15,%rsi,8)
vmovupd	%ymm2, -192(%r15,%rsi,8)
vmovupd	%ymm3, -160(%r15,%rsi,8)
vmovupd	%ymm4, -128(%r15,%rsi,8)
cmpq	$2108, %rsi
je	LBB0_17
vmovupd	-96(%rcx,%rsi,8), %ymm1
vmovupd	-64(%rcx,%rsi,8), %ymm2
vmovupd	-32(%rcx,%rsi,8), %ymm3
vmovupd	(%rcx,%rsi,8), %ymm4
vfmadd213pd	-96(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-64(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-32(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -96(%r15,%rsi,8)
vmovupd	%ymm2, -64(%r15,%rsi,8)
vmovupd	%ymm3, -32(%r15,%rsi,8)
vmovupd	%ymm4, (%r15,%rsi,8)
addq	$64, %rsi
jmp	LBB0_15
