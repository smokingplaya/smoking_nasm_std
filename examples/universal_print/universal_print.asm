; platform independent message print

extern smoking_print, smoking_panic

section .text
  hello_world db "change da world", 13, 10, "my final message. Goodbye", 10, 0

global _start 
_start:
  lea rcx, [rel hello_world]
  call smoking_print

  ;   ദ്ദി( • ᴗ - ) ✧      〜⁠(⁠꒪⁠꒳⁠꒪⁠)⁠〜
  call smoking_panic
  ; ᝰ🚬 (⚆_⚆)(⚆_⚆)(⚆_⚆)
  ; ( -_•)▄︻━一💥           ( ︶︿︶)_╭∩╮
  ; 𝐒𝐈𝐆𝐌𝐀 🤫🧏‍♂️ ALL RIGHTS RESERVED ¯\_ (ᵕ—ᴗ—)_/¯