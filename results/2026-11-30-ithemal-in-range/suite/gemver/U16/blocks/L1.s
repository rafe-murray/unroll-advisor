vmovupd	-992(%rdi,%rdx,8), %ymm2
vmovupd	-960(%rdi,%rdx,8), %ymm3
vfmadd213pd	-992(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-960(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-992(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-960(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -992(%rcx,%rdx,8)
vmovupd	%ymm3, -960(%rcx,%rdx,8)
vmovupd	-928(%rdi,%rdx,8), %ymm2
vmovupd	-896(%rdi,%rdx,8), %ymm3
vfmadd213pd	-928(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-896(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-928(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-896(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -928(%rcx,%rdx,8)
vmovupd	%ymm3, -896(%rcx,%rdx,8)
vmovupd	-864(%rdi,%rdx,8), %ymm2
vmovupd	-832(%rdi,%rdx,8), %ymm3
vfmadd213pd	-864(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-832(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-864(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-832(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -864(%rcx,%rdx,8)
vmovupd	%ymm3, -832(%rcx,%rdx,8)
vmovupd	-800(%rdi,%rdx,8), %ymm2
vmovupd	-768(%rdi,%rdx,8), %ymm3
vfmadd213pd	-800(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-768(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-800(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-768(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -800(%rcx,%rdx,8)
vmovupd	%ymm3, -768(%rcx,%rdx,8)
vmovupd	-736(%rdi,%rdx,8), %ymm2
vmovupd	-704(%rdi,%rdx,8), %ymm3
vfmadd213pd	-736(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-704(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-736(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-704(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -736(%rcx,%rdx,8)
vmovupd	%ymm3, -704(%rcx,%rdx,8)
vmovupd	-672(%rdi,%rdx,8), %ymm2
vmovupd	-640(%rdi,%rdx,8), %ymm3
vfmadd213pd	-672(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-640(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-672(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-640(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -672(%rcx,%rdx,8)
vmovupd	%ymm3, -640(%rcx,%rdx,8)
vmovupd	-608(%rdi,%rdx,8), %ymm2
vmovupd	-576(%rdi,%rdx,8), %ymm3
vfmadd213pd	-608(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-576(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-608(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-576(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -608(%rcx,%rdx,8)
vmovupd	%ymm3, -576(%rcx,%rdx,8)
vmovupd	-544(%rdi,%rdx,8), %ymm2
vmovupd	-512(%rdi,%rdx,8), %ymm3
vfmadd213pd	-544(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-512(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-544(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-512(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -544(%rcx,%rdx,8)
vmovupd	%ymm3, -512(%rcx,%rdx,8)
vmovupd	-480(%rdi,%rdx,8), %ymm2
vmovupd	-448(%rdi,%rdx,8), %ymm3
vfmadd213pd	-480(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-448(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-480(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-448(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -480(%rcx,%rdx,8)
vmovupd	%ymm3, -448(%rcx,%rdx,8)
vmovupd	-416(%rdi,%rdx,8), %ymm2
vmovupd	-384(%rdi,%rdx,8), %ymm3
vfmadd213pd	-416(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-384(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-416(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-384(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -416(%rcx,%rdx,8)
vmovupd	%ymm3, -384(%rcx,%rdx,8)
cmpq	$2044, %rdx
je	LBB0_9
vmovupd	-352(%rdi,%rdx,8), %ymm2
vmovupd	-320(%rdi,%rdx,8), %ymm3
vfmadd213pd	-352(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-320(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-352(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-320(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -352(%rcx,%rdx,8)
vmovupd	%ymm3, -320(%rcx,%rdx,8)
vmovupd	-288(%rdi,%rdx,8), %ymm2
vmovupd	-256(%rdi,%rdx,8), %ymm3
vfmadd213pd	-288(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-256(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-288(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-256(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -288(%rcx,%rdx,8)
vmovupd	%ymm3, -256(%rcx,%rdx,8)
vmovupd	-224(%rdi,%rdx,8), %ymm2
vmovupd	-192(%rdi,%rdx,8), %ymm3
vfmadd213pd	-224(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-192(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-224(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-192(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -224(%rcx,%rdx,8)
vmovupd	%ymm3, -192(%rcx,%rdx,8)
vmovupd	-160(%rdi,%rdx,8), %ymm2
vmovupd	-128(%rdi,%rdx,8), %ymm3
vfmadd213pd	-160(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-128(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-160(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-128(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -160(%rcx,%rdx,8)
vmovupd	%ymm3, -128(%rcx,%rdx,8)
vmovupd	-96(%rdi,%rdx,8), %ymm2
vmovupd	-64(%rdi,%rdx,8), %ymm3
vfmadd213pd	-96(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	-64(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-96(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	-64(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -96(%rcx,%rdx,8)
vmovupd	%ymm3, -64(%rcx,%rdx,8)
vmovupd	-32(%rdi,%rdx,8), %ymm2
vmovupd	(%rdi,%rdx,8), %ymm3
vfmadd213pd	-32(%rcx,%rdx,8), %ymm0, %ymm2
vfmadd213pd	(%rcx,%rdx,8), %ymm0, %ymm3
vfmadd231pd	-32(%r13,%rdx,8), %ymm1, %ymm2
vfmadd231pd	(%r13,%rdx,8), %ymm1, %ymm3
vmovupd	%ymm2, -32(%rcx,%rdx,8)
vmovupd	%ymm3, (%rcx,%rdx,8)
subq	$-128, %rdx
jmp	LBB0_19
