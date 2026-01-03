section .data
  ; Variáveis de mensagem
  msg_ask db 'Digite a senha secreta: '
  len_ask equ $ - msg_ask

  msg_ok db 'ACESS GRANTED! Bem-vindo ao Sistema.', 0xA
  len_ok equ $ - msg_ok

  msg_no db 'ACESS DENIED! Saindo...', 0xA
  len_no equ $ - msg_no

  segredo db '1337'

section .bss
  ; Espaço para entrada do usuário
  input resb 4;

section .text
  global _start

_start:
  ; Solicita a senha ao usuário
  mov eax, 4
  mov ebx, 1
  mov ecx, msg_ask
  mov edx, len_ask
  int 0x80

  ; Lê a entrada do usuário
  mov eax, 3
  mov ebx, 0
  mov ecx, input
  mov edx, 4
  int 0x80

  ; Compara a entrada com a senha secreta
  mov esi, input ; ponteiro para a entrada do usuário
  mov edi, segredo ; ponteiro para a senha secreta
  mov ecx, 4 ; número de bytes a comparar

  cld ; direção crescente
  repe cmpsb ; compara byte a byte do esi e edi

  jne acesso_permitido ; se a zero flag for == 1, ir para acesso_permitido

  ; Se a comparação falhar, negar acesso
  mov eax, 4
  mov ebx, 1
  mov ecx, msg_no
  mov edx, len_no
  int 0x80

  jmp sair ; sair do programa

acesso_permitido:
  ; Se a comparação for bem-sucedida, conceder acesso
  mov eax, 4
  mov ebx, 1
  mov ecx, msg_ok
  mov edx, len_ok
  int 0x80

sair:
  mov eax, 1
  mov ebx, 0
  int 0x80