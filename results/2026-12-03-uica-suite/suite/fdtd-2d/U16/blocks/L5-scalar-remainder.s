vmovsd	9600(%r9,%rax,8), %xmm4
vsubsd	9592(%r9,%rax,8), %xmm4, %xmm4
vaddsd	19192(%r8,%rax,8), %xmm4, %xmm4
vsubsd	9592(%r8,%rax,8), %xmm4, %xmm4
vfmadd213sd	9592(%r10,%rax,8), %xmm2, %xmm4
vmovsd	%xmm4, 9592(%r10,%rax,8)
vmovsd	9608(%r9,%rax,8), %xmm4
vsubsd	9600(%r9,%rax,8), %xmm4, %xmm4
vaddsd	19200(%r8,%rax,8), %xmm4, %xmm4
vsubsd	9600(%r8,%rax,8), %xmm4, %xmm4
vfmadd213sd	9600(%r10,%rax,8), %xmm2, %xmm4
vmovsd	%xmm4, 9600(%r10,%rax,8)
vmovsd	9616(%r9,%rax,8), %xmm4
vsubsd	9608(%r9,%rax,8), %xmm4, %xmm4
vaddsd	19208(%r8,%rax,8), %xmm4, %xmm4
vsubsd	9608(%r8,%rax,8), %xmm4, %xmm4
vfmadd213sd	9608(%r10,%rax,8), %xmm2, %xmm4
vmovsd	%xmm4, 9608(%r10,%rax,8)
vmovsd	9624(%r9,%rax,8), %xmm4
vsubsd	9616(%r9,%rax,8), %xmm4, %xmm4
vaddsd	19216(%r8,%rax,8), %xmm4, %xmm4
vsubsd	9616(%r8,%rax,8), %xmm4, %xmm4
vfmadd213sd	9616(%r10,%rax,8), %xmm2, %xmm4
vmovsd	%xmm4, 9616(%r10,%rax,8)
addq	$4, %rax
jne	LBB0_43
