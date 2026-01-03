# 🛡️ Assembly x86: Security & Reverse Engineering Journey

Este repositório documenta a minha jornada prática no estudo de **Baixo Nível**, **Engenharia Reversa** e **Desenvolvimento de Exploits** utilizando Assembly x86 (Intel Syntax) em ambiente Linux.

O objetivo não foi apenas aprender a sintaxe, mas entender como o software funciona "por baixo do capô" para aplicações em **Cibersegurança**.

## 🚀 Tecnologias & Ferramentas

* **Linguagem:** Assembly x86 (32-bit)
* **Compilador/Montador:** NASM & GCC (Multilib)
* **Debugger:** GDB (GNU Debugger)
* **Linker:** LD (GNU Linker)
* **Ambiente:** WSL (Ubuntu)

## 🗺️ Trilha de Evolução (Roadmap)

| Nível | Projeto | Conceitos Chave Dominados |
| :--- | :--- | :--- |
| **01** | **CrackMe Login** | Comparação de memória (`cmpsb`), Saltos Condicionais (`je/jne`), Lógica de Autenticação. |
| **02** | **The Enigma (XOR)** | Manipulação de Bits, Criptografia Simétrica, Loops e Aritmética de Ponteiros. |
| **03** | **File Injector** | Persistência de Dados, Syscalls de Arquivo (`creat`, `open`, `write`), File Descriptors. |
| **04** | **Ransomware Proto** | Combinação de Criptografia + IO de Arquivos. Lógica básica de sequestro de dados. |
| **05** | **Caesar Cipher** | Aritmética Condicional, Overflow/Wrap-around, Manipulação de Strings. |
| **06** | **The Hybrid** | Integração Assembly + C. Uso da `libc`, chamadas de função (`printf`) e Pilha (Stack Frames). |
| **07** | **The Shellcoder** | Execução de Processos (`execve`), Invocação de Shell (`/bin/sh`). Base para Exploits. |
| **08** | **The Ghost** | Engenharia Reversa Estática e Dinâmica. Análise de binários sem código-fonte usando **GDB**. |

## 🧠 Destaques de Aprendizado

### 1. Manipulação da Memória
Entendimento profundo de como registradores (`EAX`, `EBX`, `ESI`...) interagem com a memória RAM e como dados são estruturados (Little Endian, Buffers).

### 2. Syscalls do Linux
Interação direta com o Kernel sem intermediários, controlando I/O, arquivos e processos através da interrupção `int 0x80`.

### 3. Engenharia Reversa
Capacidade de analisar um binário compilado, entender seu fluxo de execução e extrair informações sensíveis (senhas, chaves) diretamente da memória usando Debuggers.

---

## ⚠️ Disclaimer

Todo o código neste repositório foi desenvolvido para **fins educacionais**. As técnicas demonstradas (Shellcode, Criptografia de Arquivos) são fundamentais para entender Malware Analysis e Red Teaming, e não devem ser usadas para fins maliciosos.

---
*Desenvolvido por Adriano Oliveira durante estudos intensivos de Arquitetura de Computadores.*