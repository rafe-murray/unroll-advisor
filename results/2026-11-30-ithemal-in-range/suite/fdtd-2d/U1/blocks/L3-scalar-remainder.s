vmovsd	-40(%rdi,%rcx,8), %xmm4
vsubsd	-9640(%rdi,%rcx,8), %xmm4, %xmm4
vfmadd213sd	-40(%r8,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, -40(%r8,%rcx,8)
vmovsd	-32(%rdi,%rcx,8), %xmm4
vsubsd	-9632(%rdi,%rcx,8), %xmm4, %xmm4
vfmadd213sd	-32(%r8,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, -32(%r8,%rcx,8)
vmovsd	-24(%rdi,%rcx,8), %xmm4
vsubsd	-9624(%rdi,%rcx,8), %xmm4, %xmm4
vfmadd213sd	-24(%r8,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, -24(%r8,%rcx,8)
vmovsd	-16(%rdi,%rcx,8), %xmm4
vsubsd	-9616(%rdi,%rcx,8), %xmm4, %xmm4
vfmadd213sd	-16(%r8,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, -16(%r8,%rcx,8)
vmovsd	-8(%rdi,%rcx,8), %xmm4
vsubsd	-9608(%rdi,%rcx,8), %xmm4, %xmm4
vfmadd213sd	-8(%r8,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, -8(%r8,%rcx,8)
vmovsd	(%rdi,%rcx,8), %xmm4
vsubsd	-9600(%rdi,%rcx,8), %xmm4, %xmm4
vfmadd213sd	(%r8,%rcx,8), %xmm0, %xmm4
vmovsd	%xmm4, (%r8,%rcx,8)
addq	$6, %rcx
cmpq	$1200, %rcx
jne	LBB0_15
