vmovupd	-2016(%rcx,%rsi,8), %ymm1
vmovupd	-1984(%rcx,%rsi,8), %ymm2
vmovupd	-1952(%rcx,%rsi,8), %ymm3
vmovupd	-1920(%rcx,%rsi,8), %ymm4
vfmadd213pd	-2016(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1984(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1952(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1920(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -2016(%r15,%rsi,8)
vmovupd	%ymm2, -1984(%r15,%rsi,8)
vmovupd	%ymm3, -1952(%r15,%rsi,8)
vmovupd	%ymm4, -1920(%r15,%rsi,8)
vmovupd	-1888(%rcx,%rsi,8), %ymm1
vmovupd	-1856(%rcx,%rsi,8), %ymm2
vmovupd	-1824(%rcx,%rsi,8), %ymm3
vmovupd	-1792(%rcx,%rsi,8), %ymm4
vfmadd213pd	-1888(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1856(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1824(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1792(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -1888(%r15,%rsi,8)
vmovupd	%ymm2, -1856(%r15,%rsi,8)
vmovupd	%ymm3, -1824(%r15,%rsi,8)
vmovupd	%ymm4, -1792(%r15,%rsi,8)
vmovupd	-1760(%rcx,%rsi,8), %ymm1
vmovupd	-1728(%rcx,%rsi,8), %ymm2
vmovupd	-1696(%rcx,%rsi,8), %ymm3
vmovupd	-1664(%rcx,%rsi,8), %ymm4
vfmadd213pd	-1760(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1728(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1696(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1664(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -1760(%r15,%rsi,8)
vmovupd	%ymm2, -1728(%r15,%rsi,8)
vmovupd	%ymm3, -1696(%r15,%rsi,8)
vmovupd	%ymm4, -1664(%r15,%rsi,8)
cmpq	$2300, %rsi
je	LBB0_18
vmovupd	-1632(%rcx,%rsi,8), %ymm1
vmovupd	-1600(%rcx,%rsi,8), %ymm2
vmovupd	-1568(%rcx,%rsi,8), %ymm3
vmovupd	-1536(%rcx,%rsi,8), %ymm4
vfmadd213pd	-1632(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1600(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1568(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1536(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -1632(%r15,%rsi,8)
vmovupd	%ymm2, -1600(%r15,%rsi,8)
vmovupd	%ymm3, -1568(%r15,%rsi,8)
vmovupd	%ymm4, -1536(%r15,%rsi,8)
vmovupd	-1504(%rcx,%rsi,8), %ymm1
vmovupd	-1472(%rcx,%rsi,8), %ymm2
vmovupd	-1440(%rcx,%rsi,8), %ymm3
vmovupd	-1408(%rcx,%rsi,8), %ymm4
vfmadd213pd	-1504(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1472(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1440(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1408(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -1504(%r15,%rsi,8)
vmovupd	%ymm2, -1472(%r15,%rsi,8)
vmovupd	%ymm3, -1440(%r15,%rsi,8)
vmovupd	%ymm4, -1408(%r15,%rsi,8)
vmovupd	-1376(%rcx,%rsi,8), %ymm1
vmovupd	-1344(%rcx,%rsi,8), %ymm2
vmovupd	-1312(%rcx,%rsi,8), %ymm3
vmovupd	-1280(%rcx,%rsi,8), %ymm4
vfmadd213pd	-1376(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1344(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1312(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1280(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -1376(%r15,%rsi,8)
vmovupd	%ymm2, -1344(%r15,%rsi,8)
vmovupd	%ymm3, -1312(%r15,%rsi,8)
vmovupd	%ymm4, -1280(%r15,%rsi,8)
vmovupd	-1248(%rcx,%rsi,8), %ymm1
vmovupd	-1216(%rcx,%rsi,8), %ymm2
vmovupd	-1184(%rcx,%rsi,8), %ymm3
vmovupd	-1152(%rcx,%rsi,8), %ymm4
vfmadd213pd	-1248(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1216(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1184(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1152(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -1248(%r15,%rsi,8)
vmovupd	%ymm2, -1216(%r15,%rsi,8)
vmovupd	%ymm3, -1184(%r15,%rsi,8)
vmovupd	%ymm4, -1152(%r15,%rsi,8)
vmovupd	-1120(%rcx,%rsi,8), %ymm1
vmovupd	-1088(%rcx,%rsi,8), %ymm2
vmovupd	-1056(%rcx,%rsi,8), %ymm3
vmovupd	-1024(%rcx,%rsi,8), %ymm4
vfmadd213pd	-1120(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-1088(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-1056(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-1024(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -1120(%r15,%rsi,8)
vmovupd	%ymm2, -1088(%r15,%rsi,8)
vmovupd	%ymm3, -1056(%r15,%rsi,8)
vmovupd	%ymm4, -1024(%r15,%rsi,8)
vmovupd	-992(%rcx,%rsi,8), %ymm1
vmovupd	-960(%rcx,%rsi,8), %ymm2
vmovupd	-928(%rcx,%rsi,8), %ymm3
vmovupd	-896(%rcx,%rsi,8), %ymm4
vfmadd213pd	-992(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-960(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-928(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-896(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -992(%r15,%rsi,8)
vmovupd	%ymm2, -960(%r15,%rsi,8)
vmovupd	%ymm3, -928(%r15,%rsi,8)
vmovupd	%ymm4, -896(%r15,%rsi,8)
vmovupd	-864(%rcx,%rsi,8), %ymm1
vmovupd	-832(%rcx,%rsi,8), %ymm2
vmovupd	-800(%rcx,%rsi,8), %ymm3
vmovupd	-768(%rcx,%rsi,8), %ymm4
vfmadd213pd	-864(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-832(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-800(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-768(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -864(%r15,%rsi,8)
vmovupd	%ymm2, -832(%r15,%rsi,8)
vmovupd	%ymm3, -800(%r15,%rsi,8)
vmovupd	%ymm4, -768(%r15,%rsi,8)
vmovupd	-736(%rcx,%rsi,8), %ymm1
vmovupd	-704(%rcx,%rsi,8), %ymm2
vmovupd	-672(%rcx,%rsi,8), %ymm3
vmovupd	-640(%rcx,%rsi,8), %ymm4
vfmadd213pd	-736(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-704(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-672(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-640(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -736(%r15,%rsi,8)
vmovupd	%ymm2, -704(%r15,%rsi,8)
vmovupd	%ymm3, -672(%r15,%rsi,8)
vmovupd	%ymm4, -640(%r15,%rsi,8)
vmovupd	-608(%rcx,%rsi,8), %ymm1
vmovupd	-576(%rcx,%rsi,8), %ymm2
vmovupd	-544(%rcx,%rsi,8), %ymm3
vmovupd	-512(%rcx,%rsi,8), %ymm4
vfmadd213pd	-608(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-576(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-544(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-512(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -608(%r15,%rsi,8)
vmovupd	%ymm2, -576(%r15,%rsi,8)
vmovupd	%ymm3, -544(%r15,%rsi,8)
vmovupd	%ymm4, -512(%r15,%rsi,8)
vmovupd	-480(%rcx,%rsi,8), %ymm1
vmovupd	-448(%rcx,%rsi,8), %ymm2
vmovupd	-416(%rcx,%rsi,8), %ymm3
vmovupd	-384(%rcx,%rsi,8), %ymm4
vfmadd213pd	-480(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-448(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-416(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-384(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -480(%r15,%rsi,8)
vmovupd	%ymm2, -448(%r15,%rsi,8)
vmovupd	%ymm3, -416(%r15,%rsi,8)
vmovupd	%ymm4, -384(%r15,%rsi,8)
vmovupd	-352(%rcx,%rsi,8), %ymm1
vmovupd	-320(%rcx,%rsi,8), %ymm2
vmovupd	-288(%rcx,%rsi,8), %ymm3
vmovupd	-256(%rcx,%rsi,8), %ymm4
vfmadd213pd	-352(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-320(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-288(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-256(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -352(%r15,%rsi,8)
vmovupd	%ymm2, -320(%r15,%rsi,8)
vmovupd	%ymm3, -288(%r15,%rsi,8)
vmovupd	%ymm4, -256(%r15,%rsi,8)
vmovupd	-224(%rcx,%rsi,8), %ymm1
vmovupd	-192(%rcx,%rsi,8), %ymm2
vmovupd	-160(%rcx,%rsi,8), %ymm3
vmovupd	-128(%rcx,%rsi,8), %ymm4
vfmadd213pd	-224(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-192(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-160(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	-128(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -224(%r15,%rsi,8)
vmovupd	%ymm2, -192(%r15,%rsi,8)
vmovupd	%ymm3, -160(%r15,%rsi,8)
vmovupd	%ymm4, -128(%r15,%rsi,8)
vmovupd	-96(%rcx,%rsi,8), %ymm1
vmovupd	-64(%rcx,%rsi,8), %ymm2
vmovupd	-32(%rcx,%rsi,8), %ymm3
vmovupd	(%rcx,%rsi,8), %ymm4
vfmadd213pd	-96(%r15,%rsi,8), %ymm0, %ymm1
vfmadd213pd	-64(%r15,%rsi,8), %ymm0, %ymm2
vfmadd213pd	-32(%r15,%rsi,8), %ymm0, %ymm3
vfmadd213pd	(%r15,%rsi,8), %ymm0, %ymm4
vmovupd	%ymm1, -96(%r15,%rsi,8)
vmovupd	%ymm2, -64(%r15,%rsi,8)
vmovupd	%ymm3, -32(%r15,%rsi,8)
vmovupd	%ymm4, (%r15,%rsi,8)
addq	$256, %rsi
jmp	LBB0_16
