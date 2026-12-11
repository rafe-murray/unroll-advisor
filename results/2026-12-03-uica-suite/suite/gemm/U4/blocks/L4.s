vmovupd	-480(%rdx,%r14,8), %ymm3
vmovupd	-448(%rdx,%r14,8), %ymm4
vmovupd	-416(%rdx,%r14,8), %ymm5
vmovupd	-384(%rdx,%r14,8), %ymm6
vfmadd213pd	-480(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-448(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-416(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	-384(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -480(%rcx,%r14,8)
vmovupd	%ymm4, -448(%rcx,%r14,8)
vmovupd	%ymm5, -416(%rcx,%r14,8)
vmovupd	%ymm6, -384(%rcx,%r14,8)
vmovupd	-352(%rdx,%r14,8), %ymm3
vmovupd	-320(%rdx,%r14,8), %ymm4
vmovupd	-288(%rdx,%r14,8), %ymm5
vmovupd	-256(%rdx,%r14,8), %ymm6
vfmadd213pd	-352(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-320(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-288(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	-256(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -352(%rcx,%r14,8)
vmovupd	%ymm4, -320(%rcx,%r14,8)
vmovupd	%ymm5, -288(%rcx,%r14,8)
vmovupd	%ymm6, -256(%rcx,%r14,8)
vmovupd	-224(%rdx,%r14,8), %ymm3
vmovupd	-192(%rdx,%r14,8), %ymm4
vmovupd	-160(%rdx,%r14,8), %ymm5
vmovupd	-128(%rdx,%r14,8), %ymm6
vfmadd213pd	-224(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-192(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-160(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	-128(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -224(%rcx,%r14,8)
vmovupd	%ymm4, -192(%rcx,%r14,8)
vmovupd	%ymm5, -160(%rcx,%r14,8)
vmovupd	%ymm6, -128(%rcx,%r14,8)
vmovupd	-96(%rdx,%r14,8), %ymm3
vmovupd	-64(%rdx,%r14,8), %ymm4
vmovupd	-32(%rdx,%r14,8), %ymm5
vmovupd	(%rdx,%r14,8), %ymm6
vfmadd213pd	-96(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-64(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-32(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -96(%rcx,%r14,8)
vmovupd	%ymm4, -64(%rcx,%r14,8)
vmovupd	%ymm5, -32(%rcx,%r14,8)
vmovupd	%ymm6, (%rcx,%r14,8)
addq	$64, %r14
cmpq	$1088, %r14
jne	LBB0_22
