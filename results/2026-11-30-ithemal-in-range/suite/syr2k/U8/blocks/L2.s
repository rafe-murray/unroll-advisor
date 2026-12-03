vmulpd	-992(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-960(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-928(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-896(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -992(%rax,%rdx,8)
vmovupd	%ymm11, -960(%rax,%rdx,8)
vmovupd	%ymm12, -928(%rax,%rdx,8)
vmovupd	%ymm13, -896(%rax,%rdx,8)
vmulpd	-864(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-832(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-800(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-768(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -864(%rax,%rdx,8)
vmovupd	%ymm11, -832(%rax,%rdx,8)
vmovupd	%ymm12, -800(%rax,%rdx,8)
vmovupd	%ymm13, -768(%rax,%rdx,8)
vmulpd	-736(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-704(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-672(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-640(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -736(%rax,%rdx,8)
vmovupd	%ymm11, -704(%rax,%rdx,8)
vmovupd	%ymm12, -672(%rax,%rdx,8)
vmovupd	%ymm13, -640(%rax,%rdx,8)
vmulpd	-608(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-576(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-544(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-512(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -608(%rax,%rdx,8)
vmovupd	%ymm11, -576(%rax,%rdx,8)
vmovupd	%ymm12, -544(%rax,%rdx,8)
vmovupd	%ymm13, -512(%rax,%rdx,8)
vmulpd	-480(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-448(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-416(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-384(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -480(%rax,%rdx,8)
vmovupd	%ymm11, -448(%rax,%rdx,8)
vmovupd	%ymm12, -416(%rax,%rdx,8)
vmovupd	%ymm13, -384(%rax,%rdx,8)
vmulpd	-352(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-320(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-288(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-256(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -352(%rax,%rdx,8)
vmovupd	%ymm11, -320(%rax,%rdx,8)
vmovupd	%ymm12, -288(%rax,%rdx,8)
vmovupd	%ymm13, -256(%rax,%rdx,8)
vmulpd	-224(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-192(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-160(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	-128(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -224(%rax,%rdx,8)
vmovupd	%ymm11, -192(%rax,%rdx,8)
vmovupd	%ymm12, -160(%rax,%rdx,8)
vmovupd	%ymm13, -128(%rax,%rdx,8)
vmulpd	-96(%rax,%rdx,8), %ymm9, %ymm10
vmulpd	-64(%rax,%rdx,8), %ymm9, %ymm11
vmulpd	-32(%rax,%rdx,8), %ymm9, %ymm12
vmulpd	(%rax,%rdx,8), %ymm9, %ymm13
vmovupd	%ymm10, -96(%rax,%rdx,8)
vmovupd	%ymm11, -64(%rax,%rdx,8)
vmovupd	%ymm12, -32(%rax,%rdx,8)
vmovupd	%ymm13, (%rax,%rdx,8)
subq	$-128, %rdx
addq	$-8, %r8
jne	LBB0_22
