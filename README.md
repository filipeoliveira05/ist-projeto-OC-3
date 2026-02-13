# Organização de Computadores - Laboratório 3: Instruction Level Parallelism

## 📋 Descrição do Projeto

Este projeto tem como objetivo explorar o funcionamento de uma arquitetura de computador em *pipeline*, bem como aplicar técnicas de otimização de código Assembly RISC-V para maximizar a eficiência de execução.

O foco principal é a análise de **hazards** (conflitos de dados, estruturais e de controlo) e a aplicação de técnicas como **Data Forwarding**, **Reordenação de Instruções** e **Loop Unrolling**.

## 🧮 Algoritmo

O programa implementa uma operação vetorial simples numa biblioteca matemática. O cálculo realizado é:

$$ C[i] = A[i] + B[i] \times A[i] $$

Onde:
- $N = 16$ (Tamanho dos vetores)
- $A$, $B$ e $C$ são vetores de inteiros de 32-bits.

## 📂 Estrutura de Ficheiros

| Ficheiro | Descrição |
| :--- | :--- |
| `prog-2.2.s` | Código base (implementação direta do ciclo). Usado para análise sem e com *forwarding*. |
| `prog-2.3.s` | Código otimizado com **Reordenação de Instruções** para minimizar *stalls*. |
| `prog-2.4.s` | Código otimizado com **Loop Unrolling (Fator 4)**. |
| `prog-2.5.s` | Código com **Loop Unrolling (Fator 3)**, incluindo tratamento de resto (já que $16 \% 3 \neq 0$). |
