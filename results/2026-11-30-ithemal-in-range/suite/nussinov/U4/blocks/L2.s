addq	$4, %r15
movl	%ebx, (%r11,%rdi,4)
addq	$40000, %r13
cmpq	%r15, %rdi
je	LBB0_19
movl	-10000(%r13), %eax
addl	-12(%rsi,%r15,4), %eax
cmpl	%eax, %ebx
cmovgl	%ebx, %eax
movl	%eax, (%r11,%rdi,4)
movl	(%r13), %r10d
addl	-8(%rsi,%r15,4), %r10d
cmpl	%r10d, %eax
cmovgl	%eax, %r10d
movl	%r10d, (%r11,%rdi,4)
movl	10000(%r13), %ebx
addl	-4(%rsi,%r15,4), %ebx
cmpl	%ebx, %r10d
cmovgl	%r10d, %ebx
movl	%ebx, (%r11,%rdi,4)
movl	20000(%r13), %eax
addl	(%rsi,%r15,4), %eax
cmpl	%eax, %ebx
jg	LBB0_18
movl	%eax, %ebx
jmp	LBB0_18
