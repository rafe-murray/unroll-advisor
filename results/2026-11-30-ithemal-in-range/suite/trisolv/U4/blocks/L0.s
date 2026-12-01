vpsubq	%ymm24, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpsubd	%xmm6, %xmm25, %xmm26
vpsubd	%xmm7, %xmm25, %xmm27
vpsubd	%xmm8, %xmm25, %xmm28
vpaddd	%xmm25, %xmm25, %xmm29
vpaddd	%xmm26, %xmm26, %xmm26
vpaddd	%xmm27, %xmm27, %xmm27
vpaddd	%xmm28, %xmm28, %xmm28
vpaddd	%xmm2, %xmm29, %xmm29
vpaddd	%xmm2, %xmm26, %xmm26
vpaddd	%xmm2, %xmm27, %xmm27
vpaddd	%xmm2, %xmm28, %xmm28
vcvtdq2pd	%xmm29, %ymm29
vcvtdq2pd	%xmm26, %ymm26
vcvtdq2pd	%xmm27, %ymm27
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm3, %ymm29, %ymm29
vdivpd	%ymm3, %ymm26, %ymm26
vdivpd	%ymm3, %ymm27, %ymm27
vdivpd	%ymm3, %ymm28, %ymm28
vmovupd	%ymm29, -480(%rax,%r13,8)
vmovupd	%ymm26, -448(%rax,%r13,8)
vmovupd	%ymm27, -416(%rax,%r13,8)
vmovupd	%ymm28, -384(%rax,%r13,8)
vpsubd	%xmm10, %xmm25, %xmm26
vpsubd	%xmm11, %xmm25, %xmm27
vpsubd	%xmm12, %xmm25, %xmm28
vpsubd	%xmm13, %xmm25, %xmm29
vpaddd	%xmm26, %xmm26, %xmm26
vpaddd	%xmm27, %xmm27, %xmm27
vpaddd	%xmm28, %xmm28, %xmm28
vpaddd	%xmm29, %xmm29, %xmm29
vpaddd	%xmm2, %xmm26, %xmm26
vpaddd	%xmm2, %xmm27, %xmm27
vpaddd	%xmm2, %xmm28, %xmm28
vpaddd	%xmm2, %xmm29, %xmm29
vcvtdq2pd	%xmm26, %ymm26
vcvtdq2pd	%xmm27, %ymm27
vcvtdq2pd	%xmm28, %ymm28
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm3, %ymm26, %ymm26
vdivpd	%ymm3, %ymm27, %ymm27
vdivpd	%ymm3, %ymm28, %ymm28
vdivpd	%ymm3, %ymm29, %ymm29
vmovupd	%ymm26, -352(%rax,%r13,8)
vmovupd	%ymm27, -320(%rax,%r13,8)
vmovupd	%ymm28, -288(%rax,%r13,8)
vmovupd	%ymm29, -256(%rax,%r13,8)
vpsubd	%xmm14, %xmm25, %xmm26
vpsubd	%xmm15, %xmm25, %xmm27
vpsubd	%xmm16, %xmm25, %xmm28
vpsubd	%xmm17, %xmm25, %xmm29
vpaddd	%xmm26, %xmm26, %xmm26
vpaddd	%xmm27, %xmm27, %xmm27
vpaddd	%xmm28, %xmm28, %xmm28
vpaddd	%xmm29, %xmm29, %xmm29
vpaddd	%xmm2, %xmm26, %xmm26
vpaddd	%xmm2, %xmm27, %xmm27
vpaddd	%xmm2, %xmm28, %xmm28
vpaddd	%xmm2, %xmm29, %xmm29
vcvtdq2pd	%xmm26, %ymm26
vcvtdq2pd	%xmm27, %ymm27
vcvtdq2pd	%xmm28, %ymm28
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm3, %ymm26, %ymm26
vdivpd	%ymm3, %ymm27, %ymm27
vdivpd	%ymm3, %ymm28, %ymm28
vdivpd	%ymm3, %ymm29, %ymm29
vmovupd	%ymm26, -224(%rax,%r13,8)
vmovupd	%ymm27, -192(%rax,%r13,8)
vmovupd	%ymm28, -160(%rax,%r13,8)
vmovupd	%ymm29, -128(%rax,%r13,8)
vpsubd	%xmm18, %xmm25, %xmm26
vpsubd	%xmm19, %xmm25, %xmm27
vpsubd	%xmm20, %xmm25, %xmm28
vpsubd	%xmm21, %xmm25, %xmm25
vpaddd	%xmm26, %xmm26, %xmm26
vpaddd	%xmm27, %xmm27, %xmm27
vpaddd	%xmm28, %xmm28, %xmm28
vpaddd	%xmm25, %xmm25, %xmm25
vpaddd	%xmm2, %xmm26, %xmm26
vpaddd	%xmm2, %xmm27, %xmm27
vpaddd	%xmm2, %xmm28, %xmm28
vcvtdq2pd	%xmm26, %ymm26
vcvtdq2pd	%xmm27, %ymm27
vcvtdq2pd	%xmm28, %ymm28
vpaddd	%xmm2, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm3, %ymm26, %ymm26
vdivpd	%ymm3, %ymm27, %ymm27
vdivpd	%ymm3, %ymm28, %ymm28
vmovupd	%ymm26, -96(%rax,%r13,8)
vmovupd	%ymm27, -64(%rax,%r13,8)
vmovupd	%ymm28, -32(%rax,%r13,8)
vdivpd	%ymm3, %ymm25, %ymm25
vmovupd	%ymm25, (%rax,%r13,8)
addq	$64, %r13
vpaddq	%ymm22, %ymm24, %ymm24
addq	$-4, %r9
jne	LBB0_8
