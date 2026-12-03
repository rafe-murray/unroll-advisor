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
addq	$16, %rsi
cmpq	$2108, %rsi
jne	LBB0_15
