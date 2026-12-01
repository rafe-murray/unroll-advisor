vmovupd	-224(%r8,%rcx,8), %ymm4
vmovupd	-192(%r8,%rcx,8), %ymm5
vmovupd	-160(%r8,%rcx,8), %ymm6
vmovupd	-128(%r8,%rcx,8), %ymm7
vsubpd	-232(%r8,%rcx,8), %ymm4, %ymm4
vsubpd	-200(%r8,%rcx,8), %ymm5, %ymm5
vsubpd	-168(%r8,%rcx,8), %ymm6, %ymm6
vsubpd	-136(%r8,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-224(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-192(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-160(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	-128(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -224(%rax,%rcx,8)
vmovupd	%ymm5, -192(%rax,%rcx,8)
vmovupd	%ymm6, -160(%rax,%rcx,8)
vmovupd	%ymm7, -128(%rax,%rcx,8)
vmovupd	-96(%r8,%rcx,8), %ymm4
vmovupd	-64(%r8,%rcx,8), %ymm5
vmovupd	-32(%r8,%rcx,8), %ymm6
vmovupd	(%r8,%rcx,8), %ymm7
vsubpd	-104(%r8,%rcx,8), %ymm4, %ymm4
vsubpd	-72(%r8,%rcx,8), %ymm5, %ymm5
vsubpd	-40(%r8,%rcx,8), %ymm6, %ymm6
vsubpd	-8(%r8,%rcx,8), %ymm7, %ymm7
vfmadd213pd	-96(%rax,%rcx,8), %ymm1, %ymm4
vfmadd213pd	-64(%rax,%rcx,8), %ymm1, %ymm5
vfmadd213pd	-32(%rax,%rcx,8), %ymm1, %ymm6
vfmadd213pd	(%rax,%rcx,8), %ymm1, %ymm7
vmovupd	%ymm4, -96(%rax,%rcx,8)
vmovupd	%ymm5, -64(%rax,%rcx,8)
vmovupd	%ymm6, -32(%rax,%rcx,8)
vmovupd	%ymm7, (%rax,%rcx,8)
addq	$32, %rcx
cmpq	$1184, %rcx
jne	LBB0_21
