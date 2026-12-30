
includelib		kernel32.lib

extern		CreateFileA:PROC
extern		ReadFile:PROC

;assemble and link
;ml64 withmem.asm /c /Zi
;link.exe withMem.obj /SUBSYSTEM:CONSOLE /ENTRY:MAIN /STACK:0x88000000,0x88000000 /DEBUG
;end assemble and link

;stack: ~2gib

;steps: 
;1.assemble and link using commands
;2.find a random data file (dont use an executable) and name it "AdwCleaner.exe" larger than 50 MiB
;3.the current path is "E:/AdwCleaner.exe", if you dont have an e: drive, change the letter to c then repeat
;	step 1

;troubleshooting:
	;random crash: check windows event viewer
	;if the crash was int3/debugexception, then CreateFileA failed
	;if the crash was ud2/illegalinstruction, then ReadFile failed
	;if the crash was stackoverflow, then you did not link with the correct option
	;if the crash was something else, i will rewrite it with less guessing
	
;security:
	;the peb write is because i am lazy, and the offset should be unused so nothing important is overwritten
	;CreateFileA is run with read permissions only, and the data file requirement is because of it not working otherwise

;why "E:/adwcleaner.exe":
	;i was originally going to use less memory but i changed my mind, and it would take 30 seconds to rewrite the path instead
	;of 29 to find and copy a random data file then rename it
	


.CODE

MAIN		PROC

mov		rax, gs:[30h]
lea		rax, [rax + 1790h]
mov		QWORD PTR[rax], rsp


sub		rsp, 1a8h

mov		rcx, 80000h

	vzeroall
				
	;clear 64 mib of stack space
	;=================================================================================================
	vpxor	ymm0, ymm0, ymm0
	vpxor	ymm1, ymm1, ymm1
	vpxor	ymm2, ymm2, ymm2
	vpxor	ymm3, ymm3, ymm3
	vpxor	ymm4, ymm4, ymm4
	vpxor	ymm5, ymm5, ymm5
	vpxor	ymm6, ymm6, ymm6
	vpxor	ymm7, ymm7, ymm7
	
	
	
	lea		rdx, [rsp + 00h]
	lea		rdi, [rsp + 20h]
	lea		rsi, [rsp + 40h]
	lea		r10, [rsp + 60h]
	lea		r11, [rsp + 80h]
	lea		r12, [rsp + 0a0h]
	lea		r13, [rsp + 0c0h]
	lea		r14, [rsp + 0e0h]
	                 
	clear64mib:
		
		vmovups		YMMWORD PTR [rdx], ymm0
		vmovups		YMMWORD PTR [rdi], ymm1
		
		sub			rdx, 100h
		sub			rdi, 100h
		
		vmovups		YMMWORD PTR [rsi], ymm2
		vmovups		YMMWORD PTR [r10], ymm3
		
		sub			rsi, 100h
		sub			r10, 100h
		
		vmovups		YMMWORD PTR [r11], ymm4
		vmovups		YMMWORD PTR [r12], ymm5
		
		sub			r11, 100h
		sub			r12, 100h
		
		vmovups		YMMWORD PTR [r13], ymm6
		vmovups		YMMWORD PTR [r14], ymm7
		
		sub			r13, 100h
		sub			r14, 100h
		
		sub			rsp, 100h
		
		dec			rcx
		test		rcx, rcx
		jnz			clear64mib
		
		add			rsp, 1000h
		mov			spl, 00h
		
	;clear errors
	
	mov		rcx, gs:[30h]
	lea		rcx, [rcx + 68h]
	mov		DWORD PTR[rcx], 0
	
	mov		QWORD PTR[rsp + 210h], rcx

add		rsp, 140h

;"e:\adwcleaner.exe"
mov		r10, 'lCwdA\:e'
mov		r11, 'xe.renae'
mov		BYTE PTR[rsp + 110h], 'e'
mov		QWORD PTR[rsp + 100h], r10
mov		QWORD PTR[rsp + 108h], r11

lea		rcx, [rsp + 100h]
mov		rdx, 080000000h          
mov		r8,  1                   
mov		r9,  0                   
mov		DWORD PTR[rsp + 32], 3 
mov		DWORD PTR[rsp + 36], 128
mov		DWORD PTR[rsp + 40], 0                                       
call	CreateFileA

cmp		rax, -1
je		cf_failed

mov		rcx, rax
lea		rdx, [rsp + 2000h]
mov		r8,  3000000h
lea		r9,  [rsp + 998h]
mov		QWORD PTR[rsp + 32], 0
call	ReadFile

mov		r9d, [rsp + 998h]
test	r9d, r9d
jz		rf_fail



	mov			rax, 7070707060606060h
	mov			QWORD PTR[rsp + 800h], rax
	
	mov			rdx, 5050505040404040h
	mov			QWORD PTR[rsp + 808h], rdx
	
	vpbroadcastd	ymm0, DWORD PTR[rsp + 804h]
	vpbroadcastd	ymm1, DWORD PTR[rsp + 800h]
	vpbroadcastd	ymm2, DWORD PTR[rsp + 80ch]
	vpbroadcastd	ymm3, DWORD PTR[rsp + 808h] 
	
	
	
	
	
	
	;2f<-20
	
	mov			r11, 0a8f2a6d0a4a2c0e0h
	mov			r10, 0dfb2a0f00402b000h
	
	mov			QWORD PTR[rsp + 1008h], r11
	mov			QWORD PTR[rsp + 1018h], r11
	mov			QWORD PTR[rsp + 1000h], r10
	mov			QWORD PTR[rsp + 1010h], r10
	
	vmovdqa		ymm9, YMMWORD PTR[rsp + 1000h]
	
	;3f<-30
	
	mov			r13, 8684828006f49896h
	mov			r12, 9492907876747270h
	
	mov			QWORD PTR[rsp + 1028h], r13
	mov			QWORD PTR[rsp + 1038h], r13
	mov			QWORD PTR[rsp + 1020h], r12
	mov			QWORD PTR[rsp + 1030h], r12
	
	vmovdqa		ymm8, YMMWORD PTR[rsp + 1020h]
	
	;4f<-40
	
	mov			r15, 5020464248286212h
	mov			r14, 14346044322452f6h
	
	mov			QWORD PTR[rsp + 1048h], r15
	mov			QWORD PTR[rsp + 1058h], r15
	mov			QWORD PTR[rsp + 1040h], r14
	mov			QWORD PTR[rsp + 1050h], r14
	
	vmovdqa		ymm7, YMMWORD PTR[rsp + 1040h]
	
	;5f<-50
	
	mov			r11, 0f8b4c2ffe27a5426h
	mov			r10, 3638643010401822h
	
	mov			QWORD PTR[rsp + 1068h], r11
	mov			QWORD PTR[rsp + 1078h], r11
	mov			QWORD PTR[rsp + 1060h], r10
	mov			QWORD PTR[rsp + 1070h], r10
	
	vmovdqa		ymm6, YMMWORD PTR[rsp + 1060h]
	
	;6f<-60
	
	mov			r13, 5020464248286212h
	mov			r12, 1434604432245208h
	
	mov			QWORD PTR[rsp + 1088h], r13
	mov			QWORD PTR[rsp + 1098h], r13
	mov			QWORD PTR[rsp + 1080h], r12
	mov			QWORD PTR[rsp + 1090h], r12
	
	vmovdqa		ymm5, YMMWORD PTR[rsp + 1080h]
	
	;7f<-70
	
	mov			r15, 00b8c4b6e4165426h
	mov			r14, 3638643010401822h
	
	mov			QWORD PTR[rsp + 10a8h], r15
	mov			QWORD PTR[rsp + 10b8h], r15
	mov			QWORD PTR[rsp + 10a0h], r14
	mov			QWORD PTR[rsp + 10b0h], r14
	
	vmovdqa		ymm4, YMMWORD PTR[rsp + 10a0h]


mov		rax, 2020202020202020h
vmovq	xmm14, rax
vpermq	ymm14, ymm14, 00000000b

vpsrlw	ymm13, ymm14, 1
vpor	ymm13, ymm13, ymm14

vmovdqa		YMMWORD PTR[rsp + 500h], ymm14
vmovdqa		YMMWORD PTR[rsp + 520h], ymm13 ;3030
	
mov		rbp, 1000h 


setupArea:
mov		rcx, 180000h
lea		rdi, [rsp + 2000h]
lea		rbx, [rsp + 3400000h]

area:
	
		vmovdqa		ymm15, YMMWORD PTR[rdi]
		vpsubb		ymm11, ymm15, ymm0
		vpshufb		ymm11, ymm4, ymm11
		vpor		ymm10, ymm10, ymm11

		
		vpsubb		ymm12, ymm15, ymm1
		vpaddusb	ymm12, ymm12, ymm0
		vpshufb		ymm12, ymm5, ymm12
		vpor		ymm10, ymm10, ymm12

		
		vpsubb		ymm13, ymm15, ymm2
		vpaddusb	ymm13, ymm13, ymm0
		vpshufb		ymm13, ymm6, ymm13
		vpor		ymm10, ymm10, ymm13
		

		
		vpsubb		ymm14, ymm15, ymm3
		vpaddusb	ymm14, ymm14, ymm0
		vpshufb		ymm14, ymm7, ymm14
		vpor		ymm10, ymm10, ymm14
		
		
		
		vmovdqa		ymm11, YMMWORD PTR[rsp + 520h]
		vpsubb		ymm11, ymm15, ymm11
		vpaddusb	ymm11, ymm11, ymm0
		vpshufb		ymm11, ymm8, ymm11
		vpor		ymm10, ymm10, ymm11
		
		vmovdqa		ymm12, YMMWORD PTR[rsp + 500h]
		vpsubb		ymm12, ymm15, ymm12
		vpaddusb	ymm12, ymm12, ymm0
		vpshufb		ymm12, ymm9, ymm12
		vpor		ymm10, ymm10, ymm12
		
		vpor		ymm10, ymm10, ymm13
		
vmovdqa		YMMWORD PTR[rbx], ymm10

add		rbx, 20h
add		rdi, 20h

sub		rcx, 1
test	rcx, rcx
jnz		area

sub		ebp, 1
test	ebp, ebp
jnz		setupArea
jmp		ok1

cfa_fail:
int		3

rf_fail:
ud2

ok1:
mov		rax, gs:[30h]
lea		rax, [rax + 1790h]
mov		rsp, QWORD PTR[rax]
ret

MAIN	ENDP
END
