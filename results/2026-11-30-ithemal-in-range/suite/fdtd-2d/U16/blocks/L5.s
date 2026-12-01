vmovupd	-984(%r9,%rax,8), %ymm4
vmovupd	-952(%r9,%rax,8), %ymm5
vsubpd	-992(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-960(%r9,%rax,8), %ymm5, %ymm5
vaddpd	8608(%r8,%rax,8), %ymm4, %ymm4
vaddpd	8640(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-992(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-960(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-992(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-960(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -992(%r10,%rax,8)
vmovupd	%ymm5, -960(%r10,%rax,8)
vmovupd	-920(%r9,%rax,8), %ymm4
vmovupd	-888(%r9,%rax,8), %ymm5
vsubpd	-928(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-896(%r9,%rax,8), %ymm5, %ymm5
vaddpd	8672(%r8,%rax,8), %ymm4, %ymm4
vaddpd	8704(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-928(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-896(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-928(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-896(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -928(%r10,%rax,8)
vmovupd	%ymm5, -896(%r10,%rax,8)
vmovupd	-856(%r9,%rax,8), %ymm4
vmovupd	-824(%r9,%rax,8), %ymm5
vsubpd	-864(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-832(%r9,%rax,8), %ymm5, %ymm5
vaddpd	8736(%r8,%rax,8), %ymm4, %ymm4
vaddpd	8768(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-864(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-832(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-864(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-832(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -864(%r10,%rax,8)
vmovupd	%ymm5, -832(%r10,%rax,8)
vmovupd	-792(%r9,%rax,8), %ymm4
vmovupd	-760(%r9,%rax,8), %ymm5
vsubpd	-800(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-768(%r9,%rax,8), %ymm5, %ymm5
vaddpd	8800(%r8,%rax,8), %ymm4, %ymm4
vaddpd	8832(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-800(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-768(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-800(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-768(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -800(%r10,%rax,8)
vmovupd	%ymm5, -768(%r10,%rax,8)
vmovupd	-728(%r9,%rax,8), %ymm4
vmovupd	-696(%r9,%rax,8), %ymm5
vsubpd	-736(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-704(%r9,%rax,8), %ymm5, %ymm5
vaddpd	8864(%r8,%rax,8), %ymm4, %ymm4
vaddpd	8896(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-736(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-704(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-736(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-704(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -736(%r10,%rax,8)
vmovupd	%ymm5, -704(%r10,%rax,8)
cmpq	$1276, %rax
je	LBB0_40
vmovupd	-664(%r9,%rax,8), %ymm4
vmovupd	-632(%r9,%rax,8), %ymm5
vsubpd	-672(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-640(%r9,%rax,8), %ymm5, %ymm5
vaddpd	8928(%r8,%rax,8), %ymm4, %ymm4
vaddpd	8960(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-672(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-640(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-672(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-640(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -672(%r10,%rax,8)
vmovupd	%ymm5, -640(%r10,%rax,8)
vmovupd	-600(%r9,%rax,8), %ymm4
vmovupd	-568(%r9,%rax,8), %ymm5
vsubpd	-608(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-576(%r9,%rax,8), %ymm5, %ymm5
vaddpd	8992(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9024(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-608(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-576(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-608(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-576(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -608(%r10,%rax,8)
vmovupd	%ymm5, -576(%r10,%rax,8)
vmovupd	-536(%r9,%rax,8), %ymm4
vmovupd	-504(%r9,%rax,8), %ymm5
vsubpd	-544(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-512(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9056(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9088(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-544(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-512(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-544(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-512(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -544(%r10,%rax,8)
vmovupd	%ymm5, -512(%r10,%rax,8)
vmovupd	-472(%r9,%rax,8), %ymm4
vmovupd	-440(%r9,%rax,8), %ymm5
vsubpd	-480(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-448(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9120(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9152(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-480(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-448(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-480(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-448(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -480(%r10,%rax,8)
vmovupd	%ymm5, -448(%r10,%rax,8)
vmovupd	-408(%r9,%rax,8), %ymm4
vmovupd	-376(%r9,%rax,8), %ymm5
vsubpd	-416(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-384(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9184(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9216(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-416(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-384(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-416(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-384(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -416(%r10,%rax,8)
vmovupd	%ymm5, -384(%r10,%rax,8)
vmovupd	-344(%r9,%rax,8), %ymm4
vmovupd	-312(%r9,%rax,8), %ymm5
vsubpd	-352(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-320(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9248(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9280(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-352(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-320(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-352(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-320(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -352(%r10,%rax,8)
vmovupd	%ymm5, -320(%r10,%rax,8)
vmovupd	-280(%r9,%rax,8), %ymm4
vmovupd	-248(%r9,%rax,8), %ymm5
vsubpd	-288(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-256(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9312(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9344(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-288(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-256(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-288(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-256(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -288(%r10,%rax,8)
vmovupd	%ymm5, -256(%r10,%rax,8)
vmovupd	-216(%r9,%rax,8), %ymm4
vmovupd	-184(%r9,%rax,8), %ymm5
vsubpd	-224(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-192(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9376(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9408(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-224(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-192(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-224(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-192(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -224(%r10,%rax,8)
vmovupd	%ymm5, -192(%r10,%rax,8)
vmovupd	-152(%r9,%rax,8), %ymm4
vmovupd	-120(%r9,%rax,8), %ymm5
vsubpd	-160(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-128(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9440(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9472(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-160(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-128(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-160(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-128(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -160(%r10,%rax,8)
vmovupd	%ymm5, -128(%r10,%rax,8)
vmovupd	-88(%r9,%rax,8), %ymm4
vmovupd	-56(%r9,%rax,8), %ymm5
vsubpd	-96(%r9,%rax,8), %ymm4, %ymm4
vsubpd	-64(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9504(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9536(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-96(%r8,%rax,8), %ymm4, %ymm4
vsubpd	-64(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-96(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	-64(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -96(%r10,%rax,8)
vmovupd	%ymm5, -64(%r10,%rax,8)
vmovupd	-24(%r9,%rax,8), %ymm4
vmovupd	8(%r9,%rax,8), %ymm5
vsubpd	-32(%r9,%rax,8), %ymm4, %ymm4
vsubpd	(%r9,%rax,8), %ymm5, %ymm5
vaddpd	9568(%r8,%rax,8), %ymm4, %ymm4
vaddpd	9600(%r8,%rax,8), %ymm5, %ymm5
vsubpd	-32(%r8,%rax,8), %ymm4, %ymm4
vsubpd	(%r8,%rax,8), %ymm5, %ymm5
vfmadd213pd	-32(%r10,%rax,8), %ymm3, %ymm4
vfmadd213pd	(%r10,%rax,8), %ymm3, %ymm5
vmovupd	%ymm4, -32(%r10,%rax,8)
vmovupd	%ymm5, (%r10,%rax,8)
subq	$-128, %rax
jmp	LBB0_39
