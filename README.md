# Trabalho semanal de IA - 14 de maio

## Trabalho Pratico - Inductive Logic Programming (ILP)

#### Como executar

1. Certifique-se de ter o SWI-Prolog instalado.
2. Salve os arquivos mini_hyper.pl (fornecido na base de codigo) e ex21_1_modified.pl na mesma pasta.
3. Abra o aplicativo do SWI-Prolog.
4. Carregue o arquivo de codigo. Para fazer isso, clique no menu superior em File > Consult... e selecione o arquivo ex21_1_modified.pl que voce salvou.
5. Agora, na tela do SWI-Prolog, digite o comando abaixo e aperte Enter:
```pl
?- induce(H).
```

### **Resolucoes**
**Exercicio 21.1**

**O que foi feito:** O exemplo negativo nex(has_daughter(pam)). foi removido do codigo original.

**Resultado:** A nova hipotese gerada pelo algoritmo e:
`H = [[has_daughter(A), parent(A,B)] / [A,B]`
Que equivale a:`has_daughter(A) :- parent(A,B).`

A modificacao altera completamente o resultado. Sem a restricao de que "Pam nao tem filha" (pois Pam e apenas mae de um homem, Bob), o programa nao precisa mais verificar o sexo do filho para fechar a logica. Ele assume a regra mais geral possivel que satisfaca os exemplos restantes: "ter filha e simplesmente ser pai/mae de alguem". Isso mostra como a falta de exemplos negativos cruciais resulta em hipoteses excessivamente generalizadas.

**Exercicio 21.2**

**Problema:** Calcular os passos de refinamento para obter a hipotese alvo da relacao predecessor a partir da hipotese inicial.

**Hipotese inicial:** `[[predecessor(X1,Y1)]/[X1,Y1], [predecessor(X2,Y2)]/[X2,Y2]`
**Hipotese alvo:**
1. `predecessor(A, B) :- parent(A, B).`
2. `predecessor(C, D) :- parent(C, E), predecessor(E, D).`


**Passos de refinamento na Clausula 1 (Caso base):**
1. Adicao do literal `parent(V1,V2).` Variaveis: `[X1,Y1,V1,V2].`
2. Unificacao de `X1 = V1.` Variaveis: `[X1,Y1,V2].`
3. Unificacao de `Y1 = V2.` Variaveis: `[X1,Y1].`
Total: 3 passos.

**Passos de refinamento na Clausula 2 (Caso recursivo):**
1. Adicao do literal `parent(V3,V4).` Variaveis: `[X2,Y2,V3,V4].`
2. Unificacao de `X2 = V3.` Variaveis: `[X2,Y2,V4].`
3. Adicao do literal `predecessor(V5,V6).` Variaveis: `[X2,Y2,V4,V5,V6].`
4. Unificacao de `V4 = V5` (conectando a variavel E). Variaveis: `[X2,Y2,V4,V6].`
5. Unificacao de `Y2 = V6` (conectando o destino D). Variaveis: `[X2,Y2,V4].`
Total: 5 passos.

**Conclusao:**
Para chegar na hipotese alvo partindo da hipotese inicial dada, o algoritmo executa exatamente 8 passos de refinamento validos.
