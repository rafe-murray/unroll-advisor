vmovsd	(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 8(%rsi,%r15,8)
vmulsd	(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-8000(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8000(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 8(%r8,%r15,8)
vmovsd	8(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 16(%rsi,%r15,8)
vmulsd	8(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7992(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8008(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 16(%r8,%r15,8)
vmovsd	16(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 24(%rsi,%r15,8)
vmulsd	16(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7984(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8016(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	16(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 24(%r8,%r15,8)
vmovsd	24(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 32(%rsi,%r15,8)
vmulsd	24(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7976(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8024(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	24(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 32(%r8,%r15,8)
vmovsd	32(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 40(%rsi,%r15,8)
vmulsd	32(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7968(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8032(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	32(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 40(%r8,%r15,8)
vmovsd	40(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 48(%rsi,%r15,8)
vmulsd	40(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7960(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8040(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	40(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 48(%r8,%r15,8)
cmpq	$1992, %r15
je	LBB0_26
vmovsd	48(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 56(%rsi,%r15,8)
vmulsd	48(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7952(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8048(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	48(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 56(%r8,%r15,8)
vmovsd	56(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 64(%rsi,%r15,8)
vmulsd	56(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7944(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8056(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	56(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 64(%r8,%r15,8)
vmovsd	64(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 72(%rsi,%r15,8)
vmulsd	64(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7936(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8064(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	64(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 72(%r8,%r15,8)
vmovsd	72(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 80(%rsi,%r15,8)
vmulsd	72(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7928(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8072(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	72(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 80(%r8,%r15,8)
vmovsd	80(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 88(%rsi,%r15,8)
vmulsd	80(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7920(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8080(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	80(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 88(%r8,%r15,8)
vmovsd	88(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 96(%rsi,%r15,8)
vmulsd	88(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7912(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8088(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	88(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 96(%r8,%r15,8)
vmovsd	96(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 104(%rsi,%r15,8)
vmulsd	96(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7904(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8096(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	96(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 104(%r8,%r15,8)
vmovsd	104(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 112(%rsi,%r15,8)
vmulsd	104(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7896(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8104(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	104(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 112(%r8,%r15,8)
vmovsd	112(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 120(%rsi,%r15,8)
vmulsd	112(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7888(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8112(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	112(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 120(%r8,%r15,8)
vmovsd	120(%rsi,%r15,8), %xmm8
vfmadd132sd	%xmm6, %xmm5, %xmm8
vdivsd	%xmm8, %xmm4, %xmm9
vmovsd	%xmm9, 128(%rsi,%r15,8)
vmulsd	120(%rdi,%r15,8), %xmm7, %xmm9
vfmadd231sd	-7880(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	8120(%rdi,%r15,8), %xmm2, %xmm9
vfmadd231sd	120(%r8,%r15,8), %xmm4, %xmm9
vdivsd	%xmm8, %xmm9, %xmm8
vmovsd	%xmm8, 128(%r8,%r15,8)
addq	$16, %r15
jmp	LBB0_21
