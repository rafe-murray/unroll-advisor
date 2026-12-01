vpaddd	-992(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-960(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-928(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	-896(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-992(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-960(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-928(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	-896(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -992(%r11,%rbx,4)
vmovdqu	%ymm2, -960(%r11,%rbx,4)
vmovdqu	%ymm3, -928(%r11,%rbx,4)
vmovdqu	%ymm4, -896(%r11,%rbx,4)
vpaddd	-864(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-832(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-800(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	-768(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-864(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-832(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-800(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	-768(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -864(%r11,%rbx,4)
vmovdqu	%ymm2, -832(%r11,%rbx,4)
vmovdqu	%ymm3, -800(%r11,%rbx,4)
vmovdqu	%ymm4, -768(%r11,%rbx,4)
vpaddd	-736(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-704(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-672(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	-640(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-736(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-704(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-672(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	-640(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -736(%r11,%rbx,4)
vmovdqu	%ymm2, -704(%r11,%rbx,4)
vmovdqu	%ymm3, -672(%r11,%rbx,4)
vmovdqu	%ymm4, -640(%r11,%rbx,4)
vpaddd	-608(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-576(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-544(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	-512(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-608(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-576(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-544(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	-512(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -608(%r11,%rbx,4)
vmovdqu	%ymm2, -576(%r11,%rbx,4)
vmovdqu	%ymm3, -544(%r11,%rbx,4)
vmovdqu	%ymm4, -512(%r11,%rbx,4)
vpaddd	-480(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-448(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-416(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	-384(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-480(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-448(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-416(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	-384(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -480(%r11,%rbx,4)
vmovdqu	%ymm2, -448(%r11,%rbx,4)
vmovdqu	%ymm3, -416(%r11,%rbx,4)
vmovdqu	%ymm4, -384(%r11,%rbx,4)
vpaddd	-352(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-320(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-288(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	-256(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-352(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-320(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-288(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	-256(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -352(%r11,%rbx,4)
vmovdqu	%ymm2, -320(%r11,%rbx,4)
vmovdqu	%ymm3, -288(%r11,%rbx,4)
vmovdqu	%ymm4, -256(%r11,%rbx,4)
vpaddd	-224(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-192(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-160(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	-128(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-224(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-192(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-160(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	-128(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -224(%r11,%rbx,4)
vmovdqu	%ymm2, -192(%r11,%rbx,4)
vmovdqu	%ymm3, -160(%r11,%rbx,4)
vmovdqu	%ymm4, -128(%r11,%rbx,4)
cmpq	$2560, %rbx
je	LBB0_13
vpaddd	-96(%rdi,%rbx,4), %ymm0, %ymm1
vpaddd	-64(%rdi,%rbx,4), %ymm0, %ymm2
vpaddd	-32(%rdi,%rbx,4), %ymm0, %ymm3
vpaddd	(%rdi,%rbx,4), %ymm0, %ymm4
vpminsd	-96(%r11,%rbx,4), %ymm1, %ymm1
vpminsd	-64(%r11,%rbx,4), %ymm2, %ymm2
vpminsd	-32(%r11,%rbx,4), %ymm3, %ymm3
vpminsd	(%r11,%rbx,4), %ymm4, %ymm4
vmovdqu	%ymm1, -96(%r11,%rbx,4)
vmovdqu	%ymm2, -64(%r11,%rbx,4)
vmovdqu	%ymm3, -32(%r11,%rbx,4)
vmovdqu	%ymm4, (%r11,%rbx,4)
addq	$256, %rbx
jmp	LBB0_11
