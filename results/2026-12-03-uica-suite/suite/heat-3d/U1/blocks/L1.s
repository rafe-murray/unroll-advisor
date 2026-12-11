vmovupd	-115200(%r13,%rsi,8), %ymm4
vmovupd	(%r13,%rsi,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230400(%r13,%rsi,8), %ymm5, %ymm5
vmovupd	-114240(%r13,%rsi,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116160(%r13,%rsi,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115192(%r13,%rsi,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115208(%r13,%rsi,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, (%rcx,%rsi,8)
addq	$4, %rsi
cmpq	$116, %rsi
jne	LBB0_15
