vmovsd	(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	9600(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
vmovsd	19200(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	28800(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
vmovsd	38400(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	48000(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
vmovsd	57600(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	67200(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
cmpq	$13363200, %rdx
je	LBB0_14
vmovsd	76800(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	86400(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
vmovsd	96000(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	105600(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
vmovsd	115200(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	124800(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
vmovsd	134400(%rcx,%rdx), %xmm4
vsubsd	(%r15,%rax,8), %xmm4, %xmm4
vfmadd213sd	%xmm3, %xmm4, %xmm4
vmovsd	%xmm4, (%rdi,%rax,8)
vmovsd	144000(%rcx,%rdx), %xmm3
vsubsd	(%r15,%rax,8), %xmm3, %xmm3
vfmadd213sd	%xmm4, %xmm3, %xmm3
vmovsd	%xmm3, (%rdi,%rax,8)
addq	$153600, %rdx
jmp	LBB0_12
