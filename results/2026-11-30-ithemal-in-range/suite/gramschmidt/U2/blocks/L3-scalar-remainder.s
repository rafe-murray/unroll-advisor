vmovsd	(%r9,%rbx), %xmm2
vdivsd	(%r11,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, (%r8,%rbx)
vmovsd	9600(%r9,%rbx), %xmm2
vdivsd	(%r11,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 9600(%r8,%rbx)
vmovsd	19200(%r9,%rbx), %xmm2
vdivsd	(%r11,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 19200(%r8,%rbx)
vmovsd	28800(%r9,%rbx), %xmm2
vdivsd	(%r11,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 28800(%r8,%rbx)
vmovsd	38400(%r9,%rbx), %xmm2
vdivsd	(%r11,%r12,8), %xmm2, %xmm2
vmovsd	%xmm2, 38400(%r8,%rbx)
addq	$48000, %rbx
cmpq	$9600000, %rbx
jne	LBB0_13
