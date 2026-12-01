; depends on: `alloc.asm`
; string.asm represents string as classic C-compatible *char

section .text

global smoking_len
; returns len of string by its pointer
;
; accepts
;   - rcx: string ptr
; returns
;   - rax length
smoking_len:
  xor rax, rax ; cleaning our "accumulator"

.loop:
  cmp byte [rcx + rax], 0
  je .done

  inc rax
  jmp .loop

.done:  
  ret

global smoking_inttostr
smoking_inttostr:
  ; todo
  ret