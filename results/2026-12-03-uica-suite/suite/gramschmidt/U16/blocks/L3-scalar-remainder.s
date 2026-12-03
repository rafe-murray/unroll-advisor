vmovsd	(%r9,%rcx), %xmm2
vdivsd	(%r11,%rbx,8), %xmm2, %xmm2
vmovsd	%xmm2, (%r8,%rcx)
vmovsd	9600(%r9,%rcx), %xmm2
vdivsd	(%r11,%rbx,8), %xmm2, %xmm2
vmovsd	%xmm2, 9600(%r8,%rcx)
vmovsd	19200(%r9,%rcx), %xmm2
vdivsd	(%r11,%rbx,8), %xmm2, %xmm2
vmovsd	%xmm2, 19200(%r8,%rcx)
vmovsd	28800(%r9,%rcx), %xmm2
vdivsd	(%r11,%rbx,8), %xmm2, %xmm2
vmovsd	%xmm2, 28800(%r8,%rcx)
vmovsd	38400(%r9,%rcx), %xmm2
vdivsd	(%r11,%rbx,8), %xmm2, %xmm2
vmovsd	%xmm2, 38400(%r8,%rcx)
addq	$48000, %rcx
cmpq	$9600000, %rcx
jne	LBB0_15
