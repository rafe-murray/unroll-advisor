vmovsd	116160(%r10,%rsi), %xmm4
vmovsd	231360(%r10,%rsi), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	960(%r10,%rsi), %xmm5, %xmm5
vmovsd	117120(%r10,%rsi), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	115200(%r10,%rsi), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	116168(%r10,%rsi), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	116152(%r10,%rsi), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, -8(%r11,%rsi)
vmovsd	116168(%r10,%rsi), %xmm4
vmovsd	231368(%r10,%rsi), %xmm5
vfmadd231sd	%xmm0, %xmm4, %xmm5
vaddsd	968(%r10,%rsi), %xmm5, %xmm5
vmovsd	117128(%r10,%rsi), %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm6
vaddsd	115208(%r10,%rsi), %xmm6, %xmm6
vmulsd	%xmm1, %xmm6, %xmm6
vmovsd	116176(%r10,%rsi), %xmm7
vfmadd231sd	%xmm5, %xmm1, %xmm6
vfmadd231sd	%xmm0, %xmm4, %xmm7
vaddsd	116160(%r10,%rsi), %xmm7, %xmm5
vfmadd213sd	%xmm6, %xmm1, %xmm5
vaddsd	%xmm5, %xmm4, %xmm4
vmovsd	%xmm4, (%r11,%rsi)
addq	$-16, %rdi
addq	$16, %r10
addq	$16, %r11
cmpq	%rdi, %rsi
jne	LBB0_18
