vaddsd	(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	9600(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	19200(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	28800(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	38400(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	48000(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	57600(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	67200(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
cmpq	$13363200, %rcx
je	LBB0_9
vaddsd	76800(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	86400(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	96000(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	105600(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	115200(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	124800(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	134400(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
vaddsd	144000(%rax,%rcx), %xmm1, %xmm1
vmovsd	%xmm1, (%r15,%rbx,8)
addq	$153600, %rcx
jmp	LBB0_7
