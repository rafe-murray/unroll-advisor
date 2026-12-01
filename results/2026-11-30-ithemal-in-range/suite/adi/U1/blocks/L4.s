vmovsd	7992(%rcx,%rdi,8), %xmm9
vfmadd213sd	7992(%rsi,%rdi,8), %xmm9, %xmm8
vmovsd	%xmm8, 7992(%rdx,%rdi,8)
decq	%rdi
cmpq	$1, %rdi
ja	LBB0_21
