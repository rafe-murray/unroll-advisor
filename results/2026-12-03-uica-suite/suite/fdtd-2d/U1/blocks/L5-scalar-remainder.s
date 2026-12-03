vmovsd	9600(%r10,%rcx,8), %xmm4
vsubsd	9592(%r10,%rcx,8), %xmm4, %xmm4
vaddsd	19192(%r11,%rcx,8), %xmm4, %xmm4
vsubsd	9592(%r11,%rcx,8), %xmm4, %xmm4
vfmadd213sd	9592(%rax,%rcx,8), %xmm2, %xmm4
vmovsd	%xmm4, 9592(%rax,%rcx,8)
vmovsd	9608(%r10,%rcx,8), %xmm4
vsubsd	9600(%r10,%rcx,8), %xmm4, %xmm4
vaddsd	19200(%r11,%rcx,8), %xmm4, %xmm4
vsubsd	9600(%r11,%rcx,8), %xmm4, %xmm4
vfmadd213sd	9600(%rax,%rcx,8), %xmm2, %xmm4
vmovsd	%xmm4, 9600(%rax,%rcx,8)
vmovsd	9616(%r10,%rcx,8), %xmm4
vsubsd	9608(%r10,%rcx,8), %xmm4, %xmm4
vaddsd	19208(%r11,%rcx,8), %xmm4, %xmm4
vsubsd	9608(%r11,%rcx,8), %xmm4, %xmm4
vfmadd213sd	9608(%rax,%rcx,8), %xmm2, %xmm4
vmovsd	%xmm4, 9608(%rax,%rcx,8)
vmovsd	9624(%r10,%rcx,8), %xmm4
vsubsd	9616(%r10,%rcx,8), %xmm4, %xmm4
vaddsd	19216(%r11,%rcx,8), %xmm4, %xmm4
vsubsd	9616(%r11,%rcx,8), %xmm4, %xmm4
vfmadd213sd	9616(%rax,%rcx,8), %xmm2, %xmm4
vmovsd	%xmm4, 9616(%rax,%rcx,8)
addq	$4, %rcx
jne	LBB0_36
