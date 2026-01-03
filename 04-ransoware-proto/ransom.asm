section .data
  filename db 'confidencial.enc', 0

  conteudo db 'ESTE DADO VALE MILHOES!', 0xA
  len_conteudo equ $ - conteudo

  chave db 'X'

  msg_done db 'Arquivo criptografado com sucesso!', 0xA
  len_msg_done equ $ - msg_done

section .bss
  fd resb 4

section .text
  global _start

_start:

  mov esi, 0
  mov bl, [chave]

cripto_loop:
  cmp esi, len_conteudo
  jge salvar_arquivo

  xor byte [conteudo + esi], bl

  inc esi
  jmp cripto_loop

salvar_arquivo:
  mov eax, 8
  mov ebx, filename
  mov ecx, 0777o
  int 0x80

  mov [fd], eax

  mov eax, 4
  mov ebx, [fd]
  mov ecx, conteudo
  mov edx, len_conteudo
  int 0x80

  mov eax, 6
  mov ebx, [fd]
  int 0x80

  mov eax, 4
  mov ebx, 1
  mov ecx, msg_done
  mov edx, len_msg_done
  int 0x80

  mov eax, 1
  mov ebx, 0
  int 0x80
  