vpaddd	-224(%rdi,%r15,4), %ymm0, %ymm1
vpaddd	-192(%rdi,%r15,4), %ymm0, %ymm2
vpaddd	-160(%rdi,%r15,4), %ymm0, %ymm3
vpaddd	-128(%rdi,%r15,4), %ymm0, %ymm4
vpminsd	-224(%r11,%r15,4), %ymm1, %ymm1
vpminsd	-192(%r11,%r15,4), %ymm2, %ymm2
vpminsd	-160(%r11,%r15,4), %ymm3, %ymm3
vpminsd	-128(%r11,%r15,4), %ymm4, %ymm4
vmovdqu	%ymm1, -224(%r11,%r15,4)
vmovdqu	%ymm2, -192(%r11,%r15,4)
vmovdqu	%ymm3, -160(%r11,%r15,4)
vmovdqu	%ymm4, -128(%r11,%r15,4)
cmpq	$2752, %r15
je	LBB0_12
vpaddd	-96(%rdi,%r15,4), %ymm0, %ymm1
vpaddd	-64(%rdi,%r15,4), %ymm0, %ymm2
vpaddd	-32(%rdi,%r15,4), %ymm0, %ymm3
vpaddd	(%rdi,%r15,4), %ymm0, %ymm4
vpminsd	-96(%r11,%r15,4), %ymm1, %ymm1
vpminsd	-64(%r11,%r15,4), %ymm2, %ymm2
vpminsd	-32(%r11,%r15,4), %ymm3, %ymm3
vpminsd	(%r11,%r15,4), %ymm4, %ymm4
vmovdqu	%ymm1, -96(%r11,%r15,4)
vmovdqu	%ymm2, -64(%r11,%r15,4)
vmovdqu	%ymm3, -32(%r11,%r15,4)
vmovdqu	%ymm4, (%r11,%r15,4)
addq	$64, %r15
jmp	LBB0_10
