vmovupd	-992(%rdx,%r14,8), %ymm3
vmovupd	-960(%rdx,%r14,8), %ymm4
vmovupd	-928(%rdx,%r14,8), %ymm5
vmovupd	-896(%rdx,%r14,8), %ymm6
vfmadd213pd	-992(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-960(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-928(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	-896(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -992(%rcx,%r14,8)
vmovupd	%ymm4, -960(%rcx,%r14,8)
vmovupd	%ymm5, -928(%rcx,%r14,8)
vmovupd	%ymm6, -896(%rcx,%r14,8)
vmovupd	-864(%rdx,%r14,8), %ymm3
vmovupd	-832(%rdx,%r14,8), %ymm4
vmovupd	-800(%rdx,%r14,8), %ymm5
vmovupd	-768(%rdx,%r14,8), %ymm6
vfmadd213pd	-864(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-832(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-800(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	-768(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -864(%rcx,%r14,8)
vmovupd	%ymm4, -832(%rcx,%r14,8)
vmovupd	%ymm5, -800(%rcx,%r14,8)
vmovupd	%ymm6, -768(%rcx,%r14,8)
vmovupd	-736(%rdx,%r14,8), %ymm3
vmovupd	-704(%rdx,%r14,8), %ymm4
vmovupd	-672(%rdx,%r14,8), %ymm5
vmovupd	-640(%rdx,%r14,8), %ymm6
vfmadd213pd	-736(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-704(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-672(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	-640(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -736(%rcx,%r14,8)
vmovupd	%ymm4, -704(%rcx,%r14,8)
vmovupd	%ymm5, -672(%rcx,%r14,8)
vmovupd	%ymm6, -640(%rcx,%r14,8)
vmovupd	-608(%rdx,%r14,8), %ymm3
vmovupd	-576(%rdx,%r14,8), %ymm4
vmovupd	-544(%rdx,%r14,8), %ymm5
vmovupd	-512(%rdx,%r14,8), %ymm6
vfmadd213pd	-608(%rcx,%r14,8), %ymm2, %ymm3
vfmadd213pd	-576(%rcx,%r14,8), %ymm2, %ymm4
vfmadd213pd	-544(%rcx,%r14,8), %ymm2, %ymm5
vfmadd213pd	-512(%rcx,%r14,8), %ymm2, %ymm6
vmovupd	%ymm3, -608(%rcx,%r14,8)
vmovupd	%ymm4, -576(%rcx,%r14,8)
vmovupd	%ymm5, -544(%rcx,%r14,8)
vmovupd	%ymm6, -512(%rcx,%r14,8)
cmpq	$1024, %r14
je	LBB0_26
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
subq	$-128, %r14
jmp	LBB0_24
