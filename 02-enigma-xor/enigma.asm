section .data
  msg db 'ATTACK AT DAWN', 0xA ; mensagem a ser criptografada
  len equ $ - msg ; tamanho da mensagem

  chave db 'K' ; chave de criptografia

section .text
  global _start

_start:
  ; imprime a mensagem original
  mov eax, 4
  mov ebx, 1
  mov ecx, msg
  mov edx, len
  int 0x80

  mov esi, 0 ; indice para percorrer a mensagem
  mov bl, [chave] ; carrega a chave de criptografia no registrador ebx, byte baixo (low)

cripto_loop:
  cmp esi, len ; compara o indice com o tamanho da mensagem
  jge imprimir_oculto ; se o indice for maior ou igual ao tamanho, pula para imprimir a mensagem oculta
 
  xor byte [msg + esi], bl ; se não, aplica o XOR entre o byte da mensagem e a chave 

  inc esi ; incrementa o indice com 1
  jmp cripto_loop ; repete o loop

imprimir_oculto:
  ; imprime a mensagem criptografada
  mov eax, 4
  mov ebx, 1
  mov ecx, msg
  mov edx, len
  int 0x80

  mov esi, 0 ; reseta o indice para descriptografar

  mov bl, [chave] ; recarrega a chave de criptografia no ebx, byte baixo (low)

decripto_loop:
  cmp esi, len ; compara o indice com o tamanho da mensagem
  jge imprimir_final ; se o indice for maior ou igual ao tamanho, pula para imprimir a mensagem final

  xor byte [msg + esi], bl ; aplica o XOR entre o byte da mensagem e a chave para descriptografar

  inc esi ; incrementa o indice com 1
  jmp decripto_loop ; repete o loop

imprimir_final:
  ; imprime a mensagem descriptografada
  mov eax, 4
  mov ebx, 1
  mov ecx, msg
  mov edx, len
  int 0x80
  
  ; finaliza o programa
  mov eax, 1
  mov ebx, 0
  int 0x80