section .data
  formato db 'Ola Hacker! O valor secreto eh: %d', 0xA, 0

  numero equ 1337

section .text
  global main
  extern printf

main:
  push numero
  push formato

  call printf

  add esp, 8

  mov eax, 0
  ret