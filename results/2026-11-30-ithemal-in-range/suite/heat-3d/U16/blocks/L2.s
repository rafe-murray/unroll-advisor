vmovupd	-115680(%r8,%r10,8), %ymm4
vmovupd	-480(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230880(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114720(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116640(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115672(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115688(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -480(%rdi,%r10,8)
vmovupd	-115648(%r8,%r10,8), %ymm4
vmovupd	-448(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230848(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114688(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116608(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115640(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115656(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -448(%rdi,%r10,8)
vmovupd	-115616(%r8,%r10,8), %ymm4
vmovupd	-416(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230816(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114656(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116576(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115608(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115624(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -416(%rdi,%r10,8)
vmovupd	-115584(%r8,%r10,8), %ymm4
vmovupd	-384(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230784(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114624(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116544(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115576(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115592(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -384(%rdi,%r10,8)
vmovupd	-115552(%r8,%r10,8), %ymm4
vmovupd	-352(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230752(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114592(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116512(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115544(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115560(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -352(%rdi,%r10,8)
vmovupd	-115520(%r8,%r10,8), %ymm4
vmovupd	-320(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230720(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114560(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116480(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115512(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115528(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -320(%rdi,%r10,8)
vmovupd	-115488(%r8,%r10,8), %ymm4
vmovupd	-288(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230688(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114528(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116448(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115480(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115496(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -288(%rdi,%r10,8)
vmovupd	-115456(%r8,%r10,8), %ymm4
vmovupd	-256(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230656(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114496(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116416(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115448(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115464(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -256(%rdi,%r10,8)
vmovupd	-115424(%r8,%r10,8), %ymm4
vmovupd	-224(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230624(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114464(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116384(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115416(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115432(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -224(%rdi,%r10,8)
vmovupd	-115392(%r8,%r10,8), %ymm4
vmovupd	-192(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230592(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114432(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116352(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115384(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115400(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -192(%rdi,%r10,8)
vmovupd	-115360(%r8,%r10,8), %ymm4
vmovupd	-160(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230560(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114400(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116320(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115352(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115368(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -160(%rdi,%r10,8)
vmovupd	-115328(%r8,%r10,8), %ymm4
vmovupd	-128(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230528(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114368(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116288(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115320(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115336(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -128(%rdi,%r10,8)
vmovupd	-115296(%r8,%r10,8), %ymm4
vmovupd	-96(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230496(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114336(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116256(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vmovupd	-115288(%r8,%r10,8), %ymm7
vfmadd231pd	%ymm2, %ymm4, %ymm7
vaddpd	-115304(%r8,%r10,8), %ymm7, %ymm7
vfmadd231pd	%ymm5, %ymm3, %ymm6
vfmadd213pd	%ymm6, %ymm3, %ymm7
vaddpd	%ymm7, %ymm4, %ymm4
vmovupd	%ymm4, -96(%rdi,%r10,8)
cmpq	$64, %r10
je	LBB0_23
vmovupd	-115264(%r8,%r10,8), %ymm4
vmovupd	-64(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230464(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114304(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116224(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115256(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115272(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -64(%rdi,%r10,8)
vmovupd	-115232(%r8,%r10,8), %ymm4
vmovupd	-32(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230432(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114272(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116192(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vfmadd231pd	%ymm5, %ymm3, %ymm6
vmovupd	-115224(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-115240(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	%ymm6, %ymm3, %ymm5
vaddpd	%ymm5, %ymm4, %ymm4
vmovupd	%ymm4, -32(%rdi,%r10,8)
vmovupd	-115200(%r8,%r10,8), %ymm4
vmovupd	(%r8,%r10,8), %ymm5
vfmadd231pd	%ymm2, %ymm4, %ymm5
vaddpd	-230400(%r8,%r10,8), %ymm5, %ymm5
vmovupd	-114240(%r8,%r10,8), %ymm6
vfmadd231pd	%ymm2, %ymm4, %ymm6
vaddpd	-116160(%r8,%r10,8), %ymm6, %ymm6
vmulpd	%ymm3, %ymm6, %ymm6
vmovupd	-115192(%r8,%r10,8), %ymm7
vfmadd231pd	%ymm2, %ymm4, %ymm7
vaddpd	-115208(%r8,%r10,8), %ymm7, %ymm7
vfmadd231pd	%ymm5, %ymm3, %ymm6
vfmadd213pd	%ymm6, %ymm3, %ymm7
vaddpd	%ymm7, %ymm4, %ymm4
vmovupd	%ymm4, (%rdi,%r10,8)
addq	$64, %r10
jmp	LBB0_22
