vmovupd	-480(%r8,%r10,8), %ymm4
vmovupd	-448(%r8,%r10,8), %ymm5
vsubpd	-10080(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-10048(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-480(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	-448(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -480(%r9,%r10,8)
vmovupd	%ymm5, -448(%r9,%r10,8)
vmovupd	-416(%r8,%r10,8), %ymm4
vmovupd	-384(%r8,%r10,8), %ymm5
vsubpd	-10016(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-9984(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-416(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	-384(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -416(%r9,%r10,8)
vmovupd	%ymm5, -384(%r9,%r10,8)
vmovupd	-352(%r8,%r10,8), %ymm4
vmovupd	-320(%r8,%r10,8), %ymm5
vsubpd	-9952(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-9920(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-352(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	-320(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -352(%r9,%r10,8)
vmovupd	%ymm5, -320(%r9,%r10,8)
vmovupd	-288(%r8,%r10,8), %ymm4
vmovupd	-256(%r8,%r10,8), %ymm5
vsubpd	-9888(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-9856(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-288(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	-256(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -288(%r9,%r10,8)
vmovupd	%ymm5, -256(%r9,%r10,8)
vmovupd	-224(%r8,%r10,8), %ymm4
vmovupd	-192(%r8,%r10,8), %ymm5
vsubpd	-9824(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-9792(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-224(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	-192(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -224(%r9,%r10,8)
vmovupd	%ymm5, -192(%r9,%r10,8)
vmovupd	-160(%r8,%r10,8), %ymm4
vmovupd	-128(%r8,%r10,8), %ymm5
vsubpd	-9760(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-9728(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-160(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	-128(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -160(%r9,%r10,8)
vmovupd	%ymm5, -128(%r9,%r10,8)
cmpq	$1152, %r10
je	LBB0_20
vmovupd	-96(%r8,%r10,8), %ymm4
vmovupd	-64(%r8,%r10,8), %ymm5
vsubpd	-9696(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-9664(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-96(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	-64(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -96(%r9,%r10,8)
vmovupd	%ymm5, -64(%r9,%r10,8)
vmovupd	-32(%r8,%r10,8), %ymm4
vmovupd	(%r8,%r10,8), %ymm5
vsubpd	-9632(%r8,%r10,8), %ymm4, %ymm4
vsubpd	-9600(%r8,%r10,8), %ymm5, %ymm5
vfmadd213pd	-32(%r9,%r10,8), %ymm1, %ymm4
vfmadd213pd	(%r9,%r10,8), %ymm1, %ymm5
vmovupd	%ymm4, -32(%r9,%r10,8)
vmovupd	%ymm5, (%r9,%r10,8)
addq	$64, %r10
jmp	LBB0_13
