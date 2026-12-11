vmulpd	-480(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-448(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-416(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-384(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -480(%rcx,%r10,8)
vmovupd	%ymm3, -448(%rcx,%r10,8)
vmovupd	%ymm4, -416(%rcx,%r10,8)
vmovupd	%ymm5, -384(%rcx,%r10,8)
vmulpd	-352(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-320(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-288(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-256(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -352(%rcx,%r10,8)
vmovupd	%ymm3, -320(%rcx,%r10,8)
vmovupd	%ymm4, -288(%rcx,%r10,8)
vmovupd	%ymm5, -256(%rcx,%r10,8)
vmulpd	-224(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-192(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-160(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	-128(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -224(%rcx,%r10,8)
vmovupd	%ymm3, -192(%rcx,%r10,8)
vmovupd	%ymm4, -160(%rcx,%r10,8)
vmovupd	%ymm5, -128(%rcx,%r10,8)
vmulpd	-96(%rcx,%r10,8), %ymm0, %ymm2
vmulpd	-64(%rcx,%r10,8), %ymm0, %ymm3
vmulpd	-32(%rcx,%r10,8), %ymm0, %ymm4
vmulpd	(%rcx,%r10,8), %ymm0, %ymm5
vmovupd	%ymm2, -96(%rcx,%r10,8)
vmovupd	%ymm3, -64(%rcx,%r10,8)
vmovupd	%ymm4, -32(%rcx,%r10,8)
vmovupd	%ymm5, (%rcx,%r10,8)
addq	$64, %r10
cmpq	$1088, %r10
jne	LBB0_16
