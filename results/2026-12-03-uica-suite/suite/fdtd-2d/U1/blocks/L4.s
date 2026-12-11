vmovupd	-96(%r11,%rsi,8), %ymm4
vmovupd	-64(%r11,%rsi,8), %ymm5
vmovupd	-32(%r11,%rsi,8), %ymm6
vmovupd	(%r11,%rsi,8), %ymm7
vsubpd	-104(%r11,%rsi,8), %ymm4, %ymm4
vsubpd	-72(%r11,%rsi,8), %ymm5, %ymm5
vsubpd	-40(%r11,%rsi,8), %ymm6, %ymm6
vsubpd	-8(%r11,%rsi,8), %ymm7, %ymm7
vfmadd213pd	-96(%rax,%rsi,8), %ymm1, %ymm4
vfmadd213pd	-64(%rax,%rsi,8), %ymm1, %ymm5
vfmadd213pd	-32(%rax,%rsi,8), %ymm1, %ymm6
vfmadd213pd	(%rax,%rsi,8), %ymm1, %ymm7
vmovupd	%ymm4, -96(%rax,%rsi,8)
vmovupd	%ymm5, -64(%rax,%rsi,8)
vmovupd	%ymm6, -32(%rax,%rsi,8)
vmovupd	%ymm7, (%rax,%rsi,8)
addq	$16, %rsi
cmpq	$1184, %rsi
jne	LBB0_20
