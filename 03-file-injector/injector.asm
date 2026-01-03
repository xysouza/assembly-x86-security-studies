section .data
  filename db 'hack.txt', 0

  conteudo db 'DADOS CONFIDENCIAS CAPTURADOS', 0xA
  len_conteudo equ $ - conteudo

  msg_sucesso db 'Arquivo criado com sucesso!', 0xA
  len_msg_sucesso equ $ - msg_sucesso

section .bss
  fd_arquivo resb 4

section .text
  global _start

_start:
  mov eax, 8
  mov ebx, filename
  mov ecx, 0777o
  int 0x80

  mov [fd_arquivo], eax

  mov eax, 4
  mov ebx, [fd_arquivo]
  mov ecx, conteudo
  mov edx, len_conteudo
  int 0x80

  mov eax, 6
  mov ebx, [fd_arquivo]
  int 0x80

  mov eax, 4
  mov ebx, 1
  mov ecx, msg_sucesso
  mov edx, len_msg_sucesso
  int 0x80

  mov eax, 1
  mov ebx, 0
  int 0x80