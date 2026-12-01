vmovupd	-115424(%rax,%r10,8), %ymm4
vmovupd	-224(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230624(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114464(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116384(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115416(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115432(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -224(%rcx,%r10,8)
vmovupd	-115392(%rax,%r10,8), %ymm4
vmovupd	-192(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230592(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114432(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116352(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115384(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115400(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -192(%rcx,%r10,8)
vmovupd	-115360(%rax,%r10,8), %ymm4
vmovupd	-160(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230560(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114400(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116320(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115352(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115368(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -160(%rcx,%r10,8)
vmovupd	-115328(%rax,%r10,8), %ymm4
vmovupd	-128(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230528(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114368(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116288(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115320(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115336(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -128(%rcx,%r10,8)
vmovupd	-115296(%rax,%r10,8), %ymm4
vmovupd	-96(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230496(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114336(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116256(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vmovupd	-115288(%rax,%r10,8), %ymm7
vfmadd231pd	%ymm2, %ymm4, %ymm7
vaddpd	-115304(%rax,%r10,8), %ymm7, %ymm7
vfmadd231pd	%ymm5, %ymm3, %ymm6
vfmadd213pd	%ymm6, %ymm3, %ymm7
vaddpd	%ymm7, %ymm4, %ymm4
vmovupd	%ymm4, -96(%rcx,%r10,8)
cmpq	$96, %r10
je	LBB0_13
vmovupd	-115264(%rax,%r10,8), %ymm4
vmovupd	-64(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230464(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114304(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116224(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115256(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115272(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -64(%rcx,%r10,8)
vmovupd	-115232(%rax,%r10,8), %ymm4
vmovupd	-32(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230432(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114272(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116192(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115224(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115240(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -32(%rcx,%r10,8)
vmovupd	-115200(%rax,%r10,8), %ymm4
vmovupd	(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230400(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114240(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116160(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vmovupd	-115192(%rax,%r10,8), %ymm7
vfmadd231pd	%ymm2, %ymm4, %ymm7
vaddpd	-115208(%rax,%r10,8), %ymm7, %ymm7
vfmadd231pd	%ymm5, %ymm3, %ymm6
vfmadd213pd	%ymm6, %ymm3, %ymm7
vaddpd	%ymm7, %ymm4, %ymm4
vmovupd	%ymm4, (%rcx,%r10,8)
addq	$32, %r10
jmp	LBB0_12
