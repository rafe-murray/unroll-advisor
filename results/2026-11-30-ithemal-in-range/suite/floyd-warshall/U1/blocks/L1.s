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
addq	$32, %r15
cmpq	$2784, %r15
jne	LBB0_10
