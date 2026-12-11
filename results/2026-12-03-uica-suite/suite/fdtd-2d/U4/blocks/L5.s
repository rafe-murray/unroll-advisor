vmovupd	-216(%r10,%rcx,8), %ymm4
vmovupd	-184(%r10,%rcx,8), %ymm5
vsubpd	-224(%r10,%rcx,8), %ymm4, %ymm4
vsubpd	-192(%r10,%rcx,8), %ymm5, %ymm5
vaddpd	9376(%r8,%rcx,8), %ymm4, %ymm4
vaddpd	9408(%r8,%rcx,8), %ymm5, %ymm5
vsubpd	-224(%r8,%rcx,8), %ymm4, %ymm4
vsubpd	-192(%r8,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-224(%r11,%rcx,8), %ymm3, %ymm4
vfmadd213pd	-192(%r11,%rcx,8), %ymm3, %ymm5
vmovupd	%ymm4, -224(%r11,%rcx,8)
vmovupd	%ymm5, -192(%r11,%rcx,8)
cmpq	$1212, %rcx
je	LBB0_38
vmovupd	-152(%r10,%rcx,8), %ymm4
vmovupd	-120(%r10,%rcx,8), %ymm5
vsubpd	-160(%r10,%rcx,8), %ymm4, %ymm4
vsubpd	-128(%r10,%rcx,8), %ymm5, %ymm5
vaddpd	9440(%r8,%rcx,8), %ymm4, %ymm4
vaddpd	9472(%r8,%rcx,8), %ymm5, %ymm5
vsubpd	-160(%r8,%rcx,8), %ymm4, %ymm4
vsubpd	-128(%r8,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-160(%r11,%rcx,8), %ymm3, %ymm4
vfmadd213pd	-128(%r11,%rcx,8), %ymm3, %ymm5
vmovupd	%ymm4, -160(%r11,%rcx,8)
vmovupd	%ymm5, -128(%r11,%rcx,8)
vmovupd	-88(%r10,%rcx,8), %ymm4
vmovupd	-56(%r10,%rcx,8), %ymm5
vsubpd	-96(%r10,%rcx,8), %ymm4, %ymm4
vsubpd	-64(%r10,%rcx,8), %ymm5, %ymm5
vaddpd	9504(%r8,%rcx,8), %ymm4, %ymm4
vaddpd	9536(%r8,%rcx,8), %ymm5, %ymm5
vsubpd	-96(%r8,%rcx,8), %ymm4, %ymm4
vsubpd	-64(%r8,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-96(%r11,%rcx,8), %ymm3, %ymm4
vfmadd213pd	-64(%r11,%rcx,8), %ymm3, %ymm5
vmovupd	%ymm4, -96(%r11,%rcx,8)
vmovupd	%ymm5, -64(%r11,%rcx,8)
vmovupd	-24(%r10,%rcx,8), %ymm4
vmovupd	8(%r10,%rcx,8), %ymm5
vsubpd	-32(%r10,%rcx,8), %ymm4, %ymm4
vsubpd	(%r10,%rcx,8), %ymm5, %ymm5
vaddpd	9568(%r8,%rcx,8), %ymm4, %ymm4
vaddpd	9600(%r8,%rcx,8), %ymm5, %ymm5
vsubpd	-32(%r8,%rcx,8), %ymm4, %ymm4
vsubpd	(%r8,%rcx,8), %ymm5, %ymm5
vfmadd213pd	-32(%r11,%rcx,8), %ymm3, %ymm4
vfmadd213pd	(%r11,%rcx,8), %ymm3, %ymm5
vmovupd	%ymm4, -32(%r11,%rcx,8)
vmovupd	%ymm5, (%r11,%rcx,8)
addq	$32, %rcx
jmp	LBB0_37
