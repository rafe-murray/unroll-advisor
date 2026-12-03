vmovupd	-2016(%r14,%r13,8), %ymm3
vmovupd	-1984(%r14,%r13,8), %ymm4
vmovupd	-1952(%r14,%r13,8), %ymm5
vmovupd	-1920(%r14,%r13,8), %ymm6
vfmadd213pd	-2016(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1984(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1952(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1920(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -2016(%rcx,%r13,8)
vmovupd	%ymm4, -1984(%rcx,%r13,8)
vmovupd	%ymm5, -1952(%rcx,%r13,8)
vmovupd	%ymm6, -1920(%rcx,%r13,8)
vmovupd	-1888(%r14,%r13,8), %ymm3
vmovupd	-1856(%r14,%r13,8), %ymm4
vmovupd	-1824(%r14,%r13,8), %ymm5
vmovupd	-1792(%r14,%r13,8), %ymm6
vfmadd213pd	-1888(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1856(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1824(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1792(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -1888(%rcx,%r13,8)
vmovupd	%ymm4, -1856(%rcx,%r13,8)
vmovupd	%ymm5, -1824(%rcx,%r13,8)
vmovupd	%ymm6, -1792(%rcx,%r13,8)
vmovupd	-1760(%r14,%r13,8), %ymm3
vmovupd	-1728(%r14,%r13,8), %ymm4
vmovupd	-1696(%r14,%r13,8), %ymm5
vmovupd	-1664(%r14,%r13,8), %ymm6
vfmadd213pd	-1760(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1728(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1696(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1664(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -1760(%rcx,%r13,8)
vmovupd	%ymm4, -1728(%rcx,%r13,8)
vmovupd	%ymm5, -1696(%rcx,%r13,8)
vmovupd	%ymm6, -1664(%rcx,%r13,8)
vmovupd	-1632(%r14,%r13,8), %ymm3
vmovupd	-1600(%r14,%r13,8), %ymm4
vmovupd	-1568(%r14,%r13,8), %ymm5
vmovupd	-1536(%r14,%r13,8), %ymm6
vfmadd213pd	-1632(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1600(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1568(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1536(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -1632(%rcx,%r13,8)
vmovupd	%ymm4, -1600(%rcx,%r13,8)
vmovupd	%ymm5, -1568(%rcx,%r13,8)
vmovupd	%ymm6, -1536(%rcx,%r13,8)
cmpq	$1024, %r13
je	LBB0_26
vmovupd	-1504(%r14,%r13,8), %ymm3
vmovupd	-1472(%r14,%r13,8), %ymm4
vmovupd	-1440(%r14,%r13,8), %ymm5
vmovupd	-1408(%r14,%r13,8), %ymm6
vfmadd213pd	-1504(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1472(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1440(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1408(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -1504(%rcx,%r13,8)
vmovupd	%ymm4, -1472(%rcx,%r13,8)
vmovupd	%ymm5, -1440(%rcx,%r13,8)
vmovupd	%ymm6, -1408(%rcx,%r13,8)
vmovupd	-1376(%r14,%r13,8), %ymm3
vmovupd	-1344(%r14,%r13,8), %ymm4
vmovupd	-1312(%r14,%r13,8), %ymm5
vmovupd	-1280(%r14,%r13,8), %ymm6
vfmadd213pd	-1376(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1344(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1312(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1280(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -1376(%rcx,%r13,8)
vmovupd	%ymm4, -1344(%rcx,%r13,8)
vmovupd	%ymm5, -1312(%rcx,%r13,8)
vmovupd	%ymm6, -1280(%rcx,%r13,8)
vmovupd	-1248(%r14,%r13,8), %ymm3
vmovupd	-1216(%r14,%r13,8), %ymm4
vmovupd	-1184(%r14,%r13,8), %ymm5
vmovupd	-1152(%r14,%r13,8), %ymm6
vfmadd213pd	-1248(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1216(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1184(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1152(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -1248(%rcx,%r13,8)
vmovupd	%ymm4, -1216(%rcx,%r13,8)
vmovupd	%ymm5, -1184(%rcx,%r13,8)
vmovupd	%ymm6, -1152(%rcx,%r13,8)
vmovupd	-1120(%r14,%r13,8), %ymm3
vmovupd	-1088(%r14,%r13,8), %ymm4
vmovupd	-1056(%r14,%r13,8), %ymm5
vmovupd	-1024(%r14,%r13,8), %ymm6
vfmadd213pd	-1120(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-1088(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-1056(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-1024(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -1120(%rcx,%r13,8)
vmovupd	%ymm4, -1088(%rcx,%r13,8)
vmovupd	%ymm5, -1056(%rcx,%r13,8)
vmovupd	%ymm6, -1024(%rcx,%r13,8)
vmovupd	-992(%r14,%r13,8), %ymm3
vmovupd	-960(%r14,%r13,8), %ymm4
vmovupd	-928(%r14,%r13,8), %ymm5
vmovupd	-896(%r14,%r13,8), %ymm6
vfmadd213pd	-992(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-960(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-928(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-896(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -992(%rcx,%r13,8)
vmovupd	%ymm4, -960(%rcx,%r13,8)
vmovupd	%ymm5, -928(%rcx,%r13,8)
vmovupd	%ymm6, -896(%rcx,%r13,8)
vmovupd	-864(%r14,%r13,8), %ymm3
vmovupd	-832(%r14,%r13,8), %ymm4
vmovupd	-800(%r14,%r13,8), %ymm5
vmovupd	-768(%r14,%r13,8), %ymm6
vfmadd213pd	-864(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-832(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-800(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-768(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -864(%rcx,%r13,8)
vmovupd	%ymm4, -832(%rcx,%r13,8)
vmovupd	%ymm5, -800(%rcx,%r13,8)
vmovupd	%ymm6, -768(%rcx,%r13,8)
vmovupd	-736(%r14,%r13,8), %ymm3
vmovupd	-704(%r14,%r13,8), %ymm4
vmovupd	-672(%r14,%r13,8), %ymm5
vmovupd	-640(%r14,%r13,8), %ymm6
vfmadd213pd	-736(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-704(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-672(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-640(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -736(%rcx,%r13,8)
vmovupd	%ymm4, -704(%rcx,%r13,8)
vmovupd	%ymm5, -672(%rcx,%r13,8)
vmovupd	%ymm6, -640(%rcx,%r13,8)
vmovupd	-608(%r14,%r13,8), %ymm3
vmovupd	-576(%r14,%r13,8), %ymm4
vmovupd	-544(%r14,%r13,8), %ymm5
vmovupd	-512(%r14,%r13,8), %ymm6
vfmadd213pd	-608(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-576(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-544(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-512(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -608(%rcx,%r13,8)
vmovupd	%ymm4, -576(%rcx,%r13,8)
vmovupd	%ymm5, -544(%rcx,%r13,8)
vmovupd	%ymm6, -512(%rcx,%r13,8)
vmovupd	-480(%r14,%r13,8), %ymm3
vmovupd	-448(%r14,%r13,8), %ymm4
vmovupd	-416(%r14,%r13,8), %ymm5
vmovupd	-384(%r14,%r13,8), %ymm6
vfmadd213pd	-480(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-448(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-416(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-384(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -480(%rcx,%r13,8)
vmovupd	%ymm4, -448(%rcx,%r13,8)
vmovupd	%ymm5, -416(%rcx,%r13,8)
vmovupd	%ymm6, -384(%rcx,%r13,8)
vmovupd	-352(%r14,%r13,8), %ymm3
vmovupd	-320(%r14,%r13,8), %ymm4
vmovupd	-288(%r14,%r13,8), %ymm5
vmovupd	-256(%r14,%r13,8), %ymm6
vfmadd213pd	-352(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-320(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-288(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-256(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -352(%rcx,%r13,8)
vmovupd	%ymm4, -320(%rcx,%r13,8)
vmovupd	%ymm5, -288(%rcx,%r13,8)
vmovupd	%ymm6, -256(%rcx,%r13,8)
vmovupd	-224(%r14,%r13,8), %ymm3
vmovupd	-192(%r14,%r13,8), %ymm4
vmovupd	-160(%r14,%r13,8), %ymm5
vmovupd	-128(%r14,%r13,8), %ymm6
vfmadd213pd	-224(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-192(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-160(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	-128(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -224(%rcx,%r13,8)
vmovupd	%ymm4, -192(%rcx,%r13,8)
vmovupd	%ymm5, -160(%rcx,%r13,8)
vmovupd	%ymm6, -128(%rcx,%r13,8)
vmovupd	-96(%r14,%r13,8), %ymm3
vmovupd	-64(%r14,%r13,8), %ymm4
vmovupd	-32(%r14,%r13,8), %ymm5
vmovupd	(%r14,%r13,8), %ymm6
vfmadd213pd	-96(%rcx,%r13,8), %ymm2, %ymm3
vfmadd213pd	-64(%rcx,%r13,8), %ymm2, %ymm4
vfmadd213pd	-32(%rcx,%r13,8), %ymm2, %ymm5
vfmadd213pd	(%rcx,%r13,8), %ymm2, %ymm6
vmovupd	%ymm3, -96(%rcx,%r13,8)
vmovupd	%ymm4, -64(%rcx,%r13,8)
vmovupd	%ymm5, -32(%rcx,%r13,8)
vmovupd	%ymm6, (%rcx,%r13,8)
addq	$256, %r13
jmp	LBB0_24
