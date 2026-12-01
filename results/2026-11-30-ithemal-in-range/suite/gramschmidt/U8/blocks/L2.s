vmovsd	(%r9,%rcx), %xmm3
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	9600(%r9,%rcx), %xmm2
vfmadd213sd	%xmm3, %xmm2, %xmm2
vmovsd	19200(%r9,%rcx), %xmm3
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	28800(%r9,%rcx), %xmm2
vfmadd213sd	%xmm3, %xmm2, %xmm2
vmovsd	38400(%r9,%rcx), %xmm3
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	48000(%r9,%rcx), %xmm2
vfmadd213sd	%xmm3, %xmm2, %xmm2
vmovsd	57600(%r9,%rcx), %xmm3
vfmadd213sd	%xmm2, %xmm3, %xmm3
vmovsd	67200(%r9,%rcx), %xmm2
vfmadd213sd	%xmm3, %xmm2, %xmm2
addq	$76800, %rcx
cmpq	$9600000, %rcx
jne	LBB0_11
