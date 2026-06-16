# CompSim Compatibilidade e Troubleshooting

## Instrução de Instruções Assembly Suportadas pelo CompSim

Este arquivo documenta as instruções Assembly utilizadas no Mini FuelTech e como garantir compatibilidade com o CompSim.

### Verificação de Compatibilidade Básica

#### Instruções Garantidamente Suportadas:

| Instrução | Tipo | Uso no Projeto | Status |
|-----------|------|-----------------|--------|
| MOV | Transferência | Atribuição de variáveis | ✓ Essencial |
| ADD | Aritmética | Incrementos e cálculos | ✓ Essencial |
| SUB | Aritmética | Decrementos | ✓ Essencial |
| CMP | Comparação | Verificações condicionais | ✓ Essencial |
| JMP | Salto | Loop e controle de fluxo | ✓ Essencial |
| JE/JL/JG/JLE/JGE | Salto Condicional | Bifurcações | ✓ Essencial |
| PUSH/POP | Pilha | Salva registros | ✓ Essencial |
| CALL/RET | Subrotina | Procedures | ✓ Essencial |
| LOOP | Iteração | Repetições | ✓ Suportada |
| INC | Incremento | Contadores | ✓ Suportada |
| SHR | Deslocamento | Divisão por potência de 2 | ✓ Suportada |
| IN/OUT | I/O | Entrada e saída | ✓ Verificar Portas |
| DIV | Divisão | Conversão de números | ⚠ Pode Variar |
| HLT | Parada | Fim de programa | ✓ Essencial |

### Instruções com Possíveis Variações Entre Simuladores

#### 1. **DIV (Divisão)**

O CompSim pode não suportar divisão nativa. Se encontrar erro com `DIV`:

**Solução Alternativa - Divisão Manual:**
```assembly
; Dividir AX por BX, resultado em AX
DividePor:
    PUSH AX
    PUSH BX
    PUSH CX
    
    MOV CX, 0           ; Quociente
    CMP AX, 0           ; Se dividendo = 0
    JE DivideZero
    CMP BX, 0           ; Se divisor = 0
    JE DivideZero
    
DivideLoop:
    CMP AX, BX
    JL DivideFim
    SUB AX, BX
    INC CX
    JMP DivideLoop
    
DivideFim:
    MOV AX, CX          ; AX = quociente
    POP CX
    POP BX
    RET
    
DivideZero:
    MOV AX, 0
    POP CX
    POP BX
    RET
```

**Onde usar no código:**
- Linha 285: `DIV BX` em EscreveNumero
- Linha 120: `DIV BX` em CalculaConsumo (EXTENSÕES.asm)

#### 2. **IN/OUT (Entrada/Saída)**

O CompSim pode usar portas diferentes. Verify:

```assembly
; Porta padrão 0: Entrada de dados
IN AX, 0              ; Lê número do usuário

; Porta padrão 1: Saída de dados
OUT AX, 1             ; Escreve número
OUT AL, 1             ; Escreve caractere
```

**Se não funcionar, tente:**
```assembly
; Algumas versões podem usar:
IN AX, 1              ; Entrada
OUT AX, 0             ; Saída

; Ou com nomes de porta específicos:
IN AX, STDIN
OUT AX, STDOUT
```

#### 3. **LOOP (Iteração)**

Nem todos os simuladores suportam `LOOP`. Alternativa:

**Original:**
```assembly
MOV CX, 10
LoopLabel:
    ; ... código ...
    LOOP LoopLabel
```

**Alternativa Universal:**
```assembly
MOV CX, 10
LoopLabel:
    ; ... código ...
    DEC CX
    CMP CX, 0
    JNE LoopLabel
```

### Problemas Comuns e Soluções

#### Problema 1: "DIV não reconhecido"

**Sintomas:**
- Erro de compilação em EscreveNumero
- Número não aparece na tela

**Solução:**
Substitua `DIV BX` por loop de subtração (veja solução de DIV acima)

#### Problema 2: "Entrada não funciona"

**Sintomas:**
- Programa congela após pedir entrada
- Entrada não é lida corretamente

**Soluções:**
1. Verifique a porta de entrada (tente 0 e 1)
2. Use formato numérico correto
3. Adicione delay entre IN/OUT:

```assembly
Delay:
    PUSH CX
    MOV CX, 100
DelayLoop:
    NOP                 ; No operation (preenchimento)
    LOOP DelayLoop
    POP CX
    RET
```

#### Problema 3: "Strings não aparecem"

**Sintomas:**
- Menu não aparece
- Mensagens não são exibidas

**Soluções:**

1. **Verificar se as strings terminam em NULL (0):**
```assembly
MSG_TESTE DB "Olá", 0    ; Correto
MSG_TESTE DB "Olá"       ; Errado - sem terminador
```

2. **Verificar sintaxe de EscreveString:**
```assembly
EscreveString:
    PUSH AX
    PUSH BX
    MOV BX, AX              ; BX = endereço da string
EscreveStringLoop:
    MOV AL, [BX]            ; Carrega caractere
    CMP AL, 0               ; Se nulo, fim
    JE EscreveStringFim
    OUT AL, 1               ; Escreve caractere
    INC BX                  ; Próximo caractere
    JMP EscreveStringLoop
EscreveStringFim:
    POP BX
    POP AX
    RET
```

#### Problema 4: "OFFSET não reconhecido"

**Sintomas:**
- Erro compilação em `MOV AX, OFFSET MSG_...`

**Solução:**
Alguns simuladores usam sintaxe diferente:

```assembly
; Tente estas alternativas:
MOV AX, OFFSET MSG_TESTE      ; Original
MOV AX, @MSG_TESTE            ; Alternativa 1
MOV AX, MSG_TESTE             ; Alternativa 2 (sem OFFSET)
LEA AX, [MSG_TESTE]           ; Alternativa 3 (Load Effective Address)
```

#### Problema 5: "Programa está muito lento"

**Soluções:**

1. Reduza o tamanho da limpeza de tela:
```assembly
; Original (deixa linhas em branco)
MOV CX, 30
; Mude para:
MOV CX, 10
```

2. Remova mensagens desnecessárias
3. Otimize loops

### Testando Compatibilidade Passo a Passo

Siga este procedimento para garantir compatibilidade:

#### Fase 1: Teste de Sintaxe
```
1. Abra o CompSim
2. Crie um arquivo teste_basico.asm
3. Copie apenas:
   DATA
       VALOR DW 100
   CODE
       START:
           MOV AX, [VALOR]
           ADD AX, 50
           HLT
       END START
4. Clique "Assemble"
5. Verifique se compila sem erros
```

#### Fase 2: Teste de I/O
```
1. Crie teste_io.asm
2. Adicione:
   - Teste de IN (entrada)
   - Teste de OUT (saída)
   - Teste com strings
3. Compile e execute
4. Verifique leitura e escrita
```

#### Fase 3: Teste de Procedures
```
1. Crie teste_proc.asm com:
   - 2 procedures simples
   - CALL/RET
   - Uso de PUSH/POP
2. Compile e execute
3. Verifique saída
```

#### Fase 4: Integração Completa
```
1. Atualize mini_fueltech.asm conforme necessário
2. Compile versão completa
3. Teste cada opção do menu
4. Verifique registros no debugger
```

### Adaptações para Diferentes Versões do CompSim

#### CompSim Versão Básica:
- Use apenas MOV, ADD, SUB, CMP, JMP, PUSH, POP, CALL, RET
- Evite DIV e LOOP
- Simplifique entrada/saída

#### CompSim com Suporte Completo:
- Todas as instruções do projeto são compatíveis
- Ideal para versão atual

#### Outros Simuladores x86 (NASM, MASM):
- Mini_fueltech.asm pode necessitar ajustes de sintaxe
- Instruções assembly são geralmente compatíveis
- Mudanças principais em diretivas de dados

### Conversão para Outras Sintaxes

Se usar outro simulador com sintaxe diferente:

**Sintaxe Atual (CompSim):**
```assembly
DATA
    RPM DW 0
CODE
    MOV AX, [RPM]
    ADD AX, 100
END START
```

**Sintaxe NASM:**
```assembly
section .data
    RPM: dw 0
section .text
    mov eax, [RPM]
    add eax, 100
```

**Sintaxe MASM:**
```assembly
.data
    RPM dw 0
.code
    mov eax, [RPM]
    add eax, 100
```

### Versão Garantidamente Compatível (Mínimo Viável)

Se encontrar muitos problemas, use esta versão reduzida:

```assembly
DATA
    RPM DW 0
    TEMP DW 20
    COMBUSTIVEL DW 100
    KM DW 0

CODE
    START:
        MOV AX, 0
        MOV [RPM], AX
        MOV AX, 20
        MOV [TEMP], AX
        MOV AX, 100
        MOV [COMBUSTIVEL], AX
        
        ; Simples menu numérico
        IN AX, 0
        CMP AX, 1
        JE Op1
        CMP AX, 2
        JE Op2
        HLT
        
    Op1:
        MOV AX, [RPM]
        ADD AX, 1000
        MOV [RPM], AX
        OUT AX, 1
        HLT
        
    Op2:
        MOV AX, [COMBUSTIVEL]
        OUT AX, 1
        HLT
        
    END START
```

### Recursos de Debugging

Ao compilar, procure por estes erros comuns:

| Erro | Causa | Solução |
|------|-------|----------|
| "Undefined symbol" | Variável não declarada em DATA | Declare a variável |
| "Invalid opcode" | Instrução não reconhecida | Verifique sintaxe |
| "Syntax error" | Erro de formatação | Verifique vírgulas e espaços |
| "Label already defined" | Label duplicado | Renomeie labels |
| "Invalid addressing mode" | Uso incorreto de registros | Verifique sintaxe MOV |

### Suporte Técnico CompSim

Para mais informações:
- Consulte manual do CompSim
- Verifique versão do simulador
- Experimente diferentes sintaxes
- Use debugger para monitorar valores em tempo real

---

**Nota:** Este guia foi preparado para máxima compatibilidade. Se persistir em erros, adapte conforme específico do seu CompSim.
