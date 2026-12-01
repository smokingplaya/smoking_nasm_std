extern WriteConsoleA, GetStdHandle; // kernel32.dll
extern smoking_len, smoking_inttostr;

section .text

global smoking_print
; accepts
;   - rcx - string ptr
smoking_print:
  sub rsp, 0x38

  mov [rsp+0x20], rcx

  call smoking_len
  mov r8d, eax

  ; STD_OUTPUT_HANDLE
  ; https://learn.microsoft.com/ru-ru/windows/console/getstdhandle
  mov ecx, -11
  call GetStdHandle

  ;                                 2 *lpBuffer
  mov rcx, rax
  mov rdx, [rsp+0x20]
  xor r9d, r9d ; r9 could be NULL   4 lpNumberOfCharsWritten
  mov qword [rsp+0x28], 0

  call WriteConsoleA

  add rsp, 0x38
  ret

global smoking_printint 
; accepts
;   - rcx - integer 
smoking_printint:
  call smoking_inttostr ; string ptr in rax
  call smoking_print