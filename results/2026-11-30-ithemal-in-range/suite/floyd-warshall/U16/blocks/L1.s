vpaddd	-2016(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1984(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1952(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1920(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-2016(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1984(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1952(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1920(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -2016(%r11,%r14,4)
vmovdqu	%ymm2, -1984(%r11,%r14,4)
vmovdqu	%ymm3, -1952(%r11,%r14,4)
vmovdqu	%ymm4, -1920(%r11,%r14,4)
vpaddd	-1888(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1856(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1824(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1792(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-1888(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1856(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1824(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1792(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -1888(%r11,%r14,4)
vmovdqu	%ymm2, -1856(%r11,%r14,4)
vmovdqu	%ymm3, -1824(%r11,%r14,4)
vmovdqu	%ymm4, -1792(%r11,%r14,4)
vpaddd	-1760(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1728(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1696(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1664(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-1760(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1728(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1696(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1664(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -1760(%r11,%r14,4)
vmovdqu	%ymm2, -1728(%r11,%r14,4)
vmovdqu	%ymm3, -1696(%r11,%r14,4)
vmovdqu	%ymm4, -1664(%r11,%r14,4)
vpaddd	-1632(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1600(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1568(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1536(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-1632(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1600(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1568(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1536(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -1632(%r11,%r14,4)
vmovdqu	%ymm2, -1600(%r11,%r14,4)
vmovdqu	%ymm3, -1568(%r11,%r14,4)
vmovdqu	%ymm4, -1536(%r11,%r14,4)
vpaddd	-1504(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1472(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1440(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1408(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-1504(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1472(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1440(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1408(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -1504(%r11,%r14,4)
vmovdqu	%ymm2, -1472(%r11,%r14,4)
vmovdqu	%ymm3, -1440(%r11,%r14,4)
vmovdqu	%ymm4, -1408(%r11,%r14,4)
vpaddd	-1376(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1344(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1312(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1280(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-1376(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1344(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1312(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1280(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -1376(%r11,%r14,4)
vmovdqu	%ymm2, -1344(%r11,%r14,4)
vmovdqu	%ymm3, -1312(%r11,%r14,4)
vmovdqu	%ymm4, -1280(%r11,%r14,4)
vpaddd	-1248(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1216(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1184(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1152(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-1248(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1216(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1184(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1152(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -1248(%r11,%r14,4)
vmovdqu	%ymm2, -1216(%r11,%r14,4)
vmovdqu	%ymm3, -1184(%r11,%r14,4)
vmovdqu	%ymm4, -1152(%r11,%r14,4)
cmpq	$2560, %r14
je	LBB0_13
vpaddd	-1120(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-1088(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-1056(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-1024(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-1120(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-1088(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-1056(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-1024(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -1120(%r11,%r14,4)
vmovdqu	%ymm2, -1088(%r11,%r14,4)
vmovdqu	%ymm3, -1056(%r11,%r14,4)
vmovdqu	%ymm4, -1024(%r11,%r14,4)
vpaddd	-992(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-960(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-928(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-896(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-992(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-960(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-928(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-896(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -992(%r11,%r14,4)
vmovdqu	%ymm2, -960(%r11,%r14,4)
vmovdqu	%ymm3, -928(%r11,%r14,4)
vmovdqu	%ymm4, -896(%r11,%r14,4)
vpaddd	-864(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-832(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-800(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-768(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-864(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-832(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-800(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-768(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -864(%r11,%r14,4)
vmovdqu	%ymm2, -832(%r11,%r14,4)
vmovdqu	%ymm3, -800(%r11,%r14,4)
vmovdqu	%ymm4, -768(%r11,%r14,4)
vpaddd	-736(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-704(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-672(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-640(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-736(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-704(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-672(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-640(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -736(%r11,%r14,4)
vmovdqu	%ymm2, -704(%r11,%r14,4)
vmovdqu	%ymm3, -672(%r11,%r14,4)
vmovdqu	%ymm4, -640(%r11,%r14,4)
vpaddd	-608(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-576(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-544(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-512(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-608(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-576(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-544(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-512(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -608(%r11,%r14,4)
vmovdqu	%ymm2, -576(%r11,%r14,4)
vmovdqu	%ymm3, -544(%r11,%r14,4)
vmovdqu	%ymm4, -512(%r11,%r14,4)
vpaddd	-480(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-448(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-416(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-384(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-480(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-448(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-416(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-384(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -480(%r11,%r14,4)
vmovdqu	%ymm2, -448(%r11,%r14,4)
vmovdqu	%ymm3, -416(%r11,%r14,4)
vmovdqu	%ymm4, -384(%r11,%r14,4)
vpaddd	-352(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-320(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-288(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-256(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-352(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-320(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-288(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-256(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -352(%r11,%r14,4)
vmovdqu	%ymm2, -320(%r11,%r14,4)
vmovdqu	%ymm3, -288(%r11,%r14,4)
vmovdqu	%ymm4, -256(%r11,%r14,4)
vpaddd	-224(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-192(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-160(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	-128(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-224(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-192(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-160(%r11,%r14,4), %ymm3, %ymm3
vpminsd	-128(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -224(%r11,%r14,4)
vmovdqu	%ymm2, -192(%r11,%r14,4)
vmovdqu	%ymm3, -160(%r11,%r14,4)
vmovdqu	%ymm4, -128(%r11,%r14,4)
vpaddd	-96(%rdi,%r14,4), %ymm0, %ymm1
vpaddd	-64(%rdi,%r14,4), %ymm0, %ymm2
vpaddd	-32(%rdi,%r14,4), %ymm0, %ymm3
vpaddd	(%rdi,%r14,4), %ymm0, %ymm4
vpminsd	-96(%r11,%r14,4), %ymm1, %ymm1
vpminsd	-64(%r11,%r14,4), %ymm2, %ymm2
vpminsd	-32(%r11,%r14,4), %ymm3, %ymm3
vpminsd	(%r11,%r14,4), %ymm4, %ymm4
vmovdqu	%ymm1, -96(%r11,%r14,4)
vmovdqu	%ymm2, -64(%r11,%r14,4)
vmovdqu	%ymm3, -32(%r11,%r14,4)
vmovdqu	%ymm4, (%r11,%r14,4)
addq	$512, %r14
jmp	LBB0_11
