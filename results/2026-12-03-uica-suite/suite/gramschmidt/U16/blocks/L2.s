vmovsd	(%r9,%rcx), %xmm3
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	9600(%r9,%rcx), %xmm2
vmovsd	19200(%r9,%rcx), %xmm4
vfmadd213sd	%xmm3, %xmm2, %xmm2
vfmadd213sd	%xmm2, %xmm4, %xmm4
vmovsd	28800(%r9,%rcx), %xmm2
vmovsd	38400(%r9,%rcx), %xmm3
vfmadd213sd	%xmm4, %xmm2, %xmm2
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	48000(%r9,%rcx), %xmm2
vmovsd	57600(%r9,%rcx), %xmm4
vfmadd213sd	%xmm3, %xmm2, %xmm2
vfmadd213sd	%xmm2, %xmm4, %xmm4
vmovsd	67200(%r9,%rcx), %xmm2
vfmadd213sd	%xmm4, %xmm2, %xmm2
cmpq	$9523200, %rcx
je	LBB0_13
vmovsd	76800(%r9,%rcx), %xmm3
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	86400(%r9,%rcx), %xmm2
vmovsd	96000(%r9,%rcx), %xmm4
vfmadd213sd	%xmm3, %xmm2, %xmm2
vfmadd213sd	%xmm2, %xmm4, %xmm4
vmovsd	105600(%r9,%rcx), %xmm2
vmovsd	115200(%r9,%rcx), %xmm3
vfmadd213sd	%xmm4, %xmm2, %xmm2
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	124800(%r9,%rcx), %xmm2
vmovsd	134400(%r9,%rcx), %xmm4
vfmadd213sd	%xmm3, %xmm2, %xmm2
vfmadd213sd	%xmm2, %xmm4, %xmm4
vmovsd	144000(%r9,%rcx), %xmm2
vfmadd213sd	%xmm4, %xmm2, %xmm2
addq	$153600, %rcx
jmp	LBB0_11
