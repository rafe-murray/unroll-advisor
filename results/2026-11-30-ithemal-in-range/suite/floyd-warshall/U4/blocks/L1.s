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
cmpq	$2688, %rbx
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
subq	$-128, %rbx
jmp	LBB0_11
