vmovupd	-115232(%r8,%rsi,8), %ymm4
vmovupd	-32(%r8,%rsi,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230432(%r8,%rsi,8), %ymm5, %ymm5
vmovupd	-114272(%r8,%rsi,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116192(%r8,%rsi,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vmovupd	-115224(%r8,%rsi,8), %ymm7
vfmadd231pd	%ymm2, %ymm4, %ymm7
vaddpd	-115240(%r8,%rsi,8), %ymm7, %ymm7
vfmadd231pd	%ymm5, %ymm3, %ymm6
vfmadd213pd	%ymm6, %ymm3, %ymm7
vaddpd	%ymm7, %ymm4, %ymm4
vmovupd	%ymm4, -32(%rdi,%rsi,8)
cmpq	$112, %rsi
je	LBB0_27
vmovupd	-115200(%r8,%rsi,8), %ymm4
vmovupd	(%r8,%rsi,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230400(%r8,%rsi,8), %ymm5, %ymm5
vmovupd	-114240(%r8,%rsi,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116160(%r8,%rsi,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vmovupd	-115192(%r8,%rsi,8), %ymm7
vfmadd231pd	%ymm2, %ymm4, %ymm7
vaddpd	-115208(%r8,%rsi,8), %ymm7, %ymm7
vfmadd231pd	%ymm5, %ymm3, %ymm6
vfmadd213pd	%ymm6, %ymm3, %ymm7
vaddpd	%ymm7, %ymm4, %ymm4
vmovupd	%ymm4, (%rdi,%rsi,8)
addq	$8, %rsi
jmp	LBB0_26
