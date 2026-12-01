extern GetCurrentProcess, NtTerminateProcess;
extern smoking_print;

section .data
  ; , 0 in the end is '\n' null terminator 🪒 
  raw_panicmsg db "thread 'main' panicked", 10, 0
  raw_panicmsg_default db 9, "tip: something went wrong", 10, 0

section .text

global smoking_panic
; panic with default message
smoking_panic:
  lea rcx, [rel raw_panicmsg_default]
  call smoking_panic_withmsg

global smoking_panic_withmsg
; accepts
;   rcx string ptr
smoking_panic_withmsg:
  push rcx
  sub rsp, 0x20

  lea rcx, [rel raw_panicmsg]
  call smoking_print

  add rsp, 0x20
  pop rcx

  call smoking_print

  sub rsp, 0x20

  ; returns handle of current process
  call GetCurrentProcess ; rax == handle

  mov rcx, rax
  mov rdx, 1
  call NtTerminateProcess

  add rsp, 0x20
  ret ; huh