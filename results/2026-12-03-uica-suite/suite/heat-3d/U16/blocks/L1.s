vmovupd	-115680(%rax,%r10,8), %ymm4
vmovupd	-480(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230880(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114720(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116640(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115672(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115688(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -480(%rcx,%r10,8)
vmovupd	-115648(%rax,%r10,8), %ymm4
vmovupd	-448(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230848(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114688(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116608(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115640(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115656(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -448(%rcx,%r10,8)
vmovupd	-115616(%rax,%r10,8), %ymm4
vmovupd	-416(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230816(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114656(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116576(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115608(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115624(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -416(%rcx,%r10,8)
vmovupd	-115584(%rax,%r10,8), %ymm4
vmovupd	-384(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230784(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114624(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116544(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115576(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115592(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -384(%rcx,%r10,8)
vmovupd	-115552(%rax,%r10,8), %ymm4
vmovupd	-352(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230752(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114592(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116512(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115544(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115560(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -352(%rcx,%r10,8)
vmovupd	-115520(%rax,%r10,8), %ymm4
vmovupd	-320(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230720(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114560(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116480(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115512(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115528(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -320(%rcx,%r10,8)
vmovupd	-115488(%rax,%r10,8), %ymm4
vmovupd	-288(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230688(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114528(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116448(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115480(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115496(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -288(%rcx,%r10,8)
vmovupd	-115456(%rax,%r10,8), %ymm4
vmovupd	-256(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230656(%rax,%r10,8), %ymm5, %ymm5
vmovupd	-114496(%rax,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116416(%rax,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115448(%rax,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115464(%rax,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -256(%rcx,%r10,8)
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
cmpq	$64, %r10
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
addq	$64, %r10
jmp	LBB0_12
