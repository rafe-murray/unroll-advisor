addq	$16, %r15
movl	%edx, (%r11,%rdi,4)
addq	$160000, %r14
cmpq	%r15, %rdi
je	LBB0_49
movl	-70000(%r14), %eax
addl	-60(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_18
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	-60000(%r14), %eax
addl	-56(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_20
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	-50000(%r14), %eax
addl	-52(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_22
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	-40000(%r14), %eax
addl	-48(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_24
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	-30000(%r14), %eax
addl	-44(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_26
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	-20000(%r14), %eax
addl	-40(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_28
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	-10000(%r14), %eax
addl	-36(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_30
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	(%r14), %eax
addl	-32(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_32
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	10000(%r14), %eax
addl	-28(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_34
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	20000(%r14), %eax
addl	-24(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_36
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	30000(%r14), %eax
addl	-20(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_38
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	40000(%r14), %eax
addl	-16(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_40
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	50000(%r14), %eax
addl	-12(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_42
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	60000(%r14), %eax
addl	-8(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_44
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	70000(%r14), %eax
addl	-4(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_46
movl	%eax, %edx
movl	%edx, (%r11,%rdi,4)
movl	80000(%r14), %eax
addl	(%rsi,%r15,4), %eax
cmpl	%eax, %edx
jg	LBB0_48
movl	%eax, %edx
jmp	LBB0_48
