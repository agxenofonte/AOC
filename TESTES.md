# Mini FuelTech - Checklist e Testes

## Resumo do Projeto

**Nome:** Mini FuelTech - Simulador de ECU  
**Linguagem:** Assembly (CompSim)  
**Tipo:** Projeto Acadêmico  
**Status:** Pronto para Implementação  

---

## Checklist de Requisitos Acadêmicos

### ✓ Manipulação de Dados e Estruturas

- [x] **Variáveis (Words):** 6 sensores principais
  - RPM, TEMP, COMBUSTIVEL, OLEO, BATERIA, KM
  
- [x] **Arrays:** Histórico de eventos (10 posições)
  - HISTORICO: Buffer para armazenar últimos eventos
  - EVENTO_INDEX: Controle de índice

- [x] **Flags de Controle:** MOTOR_LIGADO, DIAGNOSTICO_ATIVO

- [x] **Limites e Configurações:** RPM_MIN, RPM_MAX, TEMP_CRITICA, etc.

- [x] **Strings:** 20+ mensagens de interface

### ✓ Estruturas de Controle de Fluxo

- [x] **Condicionais (CMP/JE/JL/JG/JLE/JGE):**
  - Validação de RPM máximo
  - Verificação de limites de temperatura
  - Detecção de combustível baixo
  - Controle de voltagem da bateria
  
- [x] **Loops:**
  - MenuPrincipal (loop principal)
  - EscreveString (loop de caracteres)
  - EscreveNumero (loop de dígitos)
  - HistoricoLoop (iteração sobre eventos)
  
- [x] **Chamadas de Função (CALL/RET):**
  - 8+ procedures principais
  - Rotinas auxiliares de I/O

### ✓ Criatividade na Solução

- [x] **Simulação Realista:**
  - Relação entre RPM e consumo de combustível
  - Temperatura ligada ao RPM
  - Efeitos de aceleração/frenagem
  
- [x] **Sistema de Histórico:**
  - Registra eventos com códigos
  - Buffer circular para últimos 10 eventos
  
- [x] **Diagnóstico Inteligente:**
  - 4 verificações de estado crítico
  - Alertas contextualizados

- [x] **Extensibilidade:**
  - Arquivo EXTENSOES.asm com 9 melhorias opcionais
  - Estrutura modular para fácil expansão

### ✓ Interação Usuário-Computador

- [x] **Menu Interativo:**
  - 7 opções principais
  - Entrada clara de opções

- [x] **Entrada de Dados:**
  - Leitura de opção do menu
  - Leitura de distância para viagem

- [x] **Saída de Dados:**
  - Painel detalhado de sensores
  - Mensagens de operação
  - Histórico de eventos
  - Relatório de diagnóstico

---

## Checklist de Funcionalidades

### Menu Principal
- [x] Opção 1: Visualizar painel
- [x] Opção 2: Acelerar motor
- [x] Opção 3: Frear/reduzir RPM
- [x] Opção 4: Simular viagem
- [x] Opção 5: Executar diagnóstico
- [x] Opção 6: Exibir histórico
- [x] Opção 7: Sair

### Painel (Opção 1)
- [x] Exibir RPM atual
- [x] Exibir Temperatura
- [x] Exibir Nível de Combustível
- [x] Exibir Status do Óleo
- [x] Exibir Tensão da Bateria
- [x] Exibir Quilometragem

### Aceleração (Opção 2)
- [x] Aumentar RPM em 1500
- [x] Limitar RPM ao máximo (7500)
- [x] Aumentar temperatura em 5°C
- [x] Consumir combustível em 5%
- [x] Registrar evento

### Frenagem (Opção 3)
- [x] Reduzir RPM em 2000
- [x] Limitar RPM ao mínimo (0)
- [x] Reduzir temperatura em 3°C
- [x] Manter temperatura mínima (20°C)
- [x] Registrar evento

### Simulação de Viagem (Opção 4)
- [x] Solicitar distância do usuário
- [x] Atualizar quilometragem
- [x] Consumir combustível (1 km = 1%)
- [x] Aumentar temperatura proporcionalmente
- [x] Registrar evento

### Diagnóstico (Opção 5)
- [x] Verificar temperatura > 110°C
- [x] Verificar combustível < 10%
- [x] Verificar bateria < 11V
- [x] Verificar RPM > 7500
- [x] Exibir alertas ou "Sistema OK"

### Histórico (Opção 6)
- [x] Exibir últimos 10 eventos
- [x] Mostrar "Nenhum evento" se vazio
- [x] Buffer circular (descarta eventos antigos)

### Rotinas Auxiliares
- [x] InicializarSistema
- [x] EscreveString
- [x] EscreveQuebra
- [x] EscreveNumero
- [x] LimparTela
- [x] LerOpcao
- [x] RegistrarEvento
- [x] PauseExecucao

---

## Plano de Testes

### Fase 1: Compilação
```
[ ] Abrir CompSim
[ ] Carregar mini_fueltech.asm
[ ] Clicar em "Assemble"
[ ] Verificar se compila sem erros
[ ] Clicar em "Run"
[ ] Verificar se inicia sem crash
```

### Fase 2: Menu Principal
```
[ ] Menu aparece na tela
[ ] 7 opções visíveis
[ ] "Digite sua opção:" aparece
[ ] Entrada responde aos números 1-7
[ ] Opção inválida volta ao menu
[ ] Opção 7 encerra corretamente
```

### Fase 3: Opção 1 - Painel
```
[ ] Painel exibe título
[ ] RPM aparece (valor inicial: 0)
[ ] TEMP aparece (valor inicial: 20)
[ ] COMBUSTIVEL aparece (valor inicial: 100)
[ ] OLEO aparece (valor inicial: OK)
[ ] BATERIA aparece (valor inicial: 13)
[ ] KM aparece (valor inicial: 0)
[ ] "Pressione enter para continuar" funciona
```

### Fase 4: Opção 2 - Acelerar
```
[ ] Mensagem "Acelerando motor..." aparece
[ ] RPM aumenta de 0 para 1500
[ ] TEMP aumenta de 20 para 25
[ ] COMBUSTIVEL diminui de 100 para 95
[ ] Evento registrado
[ ] Volta ao menu
[ ] Testar aceleração múltipla (RPM não ultrapassa 7500)
```

### Fase 5: Opção 3 - Frear
```
[ ] Mensagem "Reduzindo velocidade..." aparece
[ ] RPM diminui
[ ] TEMP diminui
[ ] Combustível não muda
[ ] Evento registrado
[ ] RPM não fica negativo
[ ] TEMP não fica abaixo de 20°C
```

### Fase 6: Opção 4 - Simular Viagem
```
[ ] Mensagem solicita distância
[ ] Ler entrada do usuário (ex: 50)
[ ] KM aumenta (0 → 50)
[ ] COMBUSTIVEL diminui (100 → 50)
[ ] TEMP aumenta (~20°C)
[ ] Evento registrado
[ ] Volta ao menu
```

### Fase 7: Opção 5 - Diagnóstico
```
[ ] Exibe "===== DIAGNÓSTICO ====="
[ ] Com valores normais: exibe "Sistema: OK"
[ ] Com TEMP > 110: exibe alerta de superaquecimento
[ ] Com COMBUSTIVEL < 10: exibe alerta de combustível baixo
[ ] Com BATERIA < 11: exibe alerta de bateria
[ ] Com RPM > 7500: exibe alerta de corte de giro
```

### Fase 8: Opção 6 - Histórico
```
[ ] Exibe "===== HISTÓRICO ====="
[ ] Sem eventos: exibe "Nenhum evento registrado"
[ ] Após operações: exibe eventos (codificados como números)
[ ] Máximo 10 eventos
[ ] Eventos antigos são removidos quando buffer cheio
```

### Fase 9: Ciclo Completo
```
[ ] Acelerar 5 vezes
[ ] Ver painel (RPM: 7500, TEMP: 45, COMBUSTIVEL: 75)
[ ] Frear 3 vezes
[ ] Simular viagem 30 km
[ ] Executar diagnóstico
[ ] Ver histórico
[ ] Sair do programa
```

### Fase 10: Casos Extremos
```
[ ] Combustível em 0 (viagem infinita?)
[ ] Temperatura máxima (aquecimento contínuo)
[ ] RPM máxima (múltiplas acelerações)
[ ] Histórico cheio (mais de 10 eventos)
[ ] Menu inválido (digitar 8 ou 0)
```

---

## Exemplos de Uso e Cenários

### Cenário 1: Inicialização e Painel
```
Ação:
1. Iniciar programa
2. Digitar 1 (Visualizar painel)
3. Digitar qualquer coisa para continuar

Resultado Esperado:
RPM: 0
TEMP: 20
COMBUSTIVEL: 100
OLEO: OK
BATERIA: 13
KM: 0
```

### Cenário 2: Viagem Curta
```
Ações:
1. Menu → 2 (Acelerar)
2. Menu → 1 (Painel) → ver mudanças
3. Menu → 4 (Viagem) → digitar 25
4. Menu → 1 (Painel) → ver quilometragem e combustível

Resultado Esperado:
Primeira aceleração:
  RPM: 1500, TEMP: 25, COMBUSTIVEL: 95
Depois viagem 25 km:
  KM: 25, COMBUSTIVEL: 70
```

### Cenário 3: Diagnóstico com Alerta
```
Ações:
1. Menu → 2 (Acelerar) → 5 vezes
2. Menu → 5 (Diagnóstico)

Resultado Esperado:
ALERTA: Corte de giro ativado!
(Pois RPM > 7500)
```

### Cenário 4: Histórico de Eventos
```
Ações:
1. Menu → 2 (Acelerar)
2. Menu → 3 (Frear)
3. Menu → 4 (Viagem) → 50
4. Menu → 6 (Histórico)

Resultado Esperado:
===== HISTÓRICO =====
3  <- RPM alterado
3  <- RPM alterado
4  <- Viagem realizada
```

### Cenário 5: Combustível Crítico
```
Ações:
1. Menu → 4 (Viagem) → 95 (deixa 5% combustível)
2. Menu → 5 (Diagnóstico)

Resultado Esperado:
ALERTA: Combustível baixo!
```

---

## Pontos de Validação para Professor

### 1. Manipulação de Dados
- [x] Múltiplas variáveis de diferentes tipos
- [x] Array para histórico
- [x] Flags de controle
- [x] String array

### 2. Estruturas de Controle
- [x] Condicionais (IF/ELSE implementado com CMP/JE)
- [x] Loops (LOOP e JMP repetido)
- [x] Calls/Returns (procedures)

### 3. Organização de Código
- [x] Separação clara em DATA e CODE
- [x] Procedures bem nomeadas
- [x] Comentários explicativos
- [x] Estrutura modular

### 4. Funcionalidades Solicitadas
- [x] Monitoramento de 6 sensores
- [x] Menu com 7 opções
- [x] Painel informativo
- [x] Aceleração (efeitos no sistema)
- [x] Frenagem (efeitos no sistema)
- [x] Simulação de viagem
- [x] Diagnóstico com 4 verificações
- [x] Histórico de eventos

### 5. Interação Usuário-Computador
- [x] Menu interativo
- [x] Entrada do usuário
- [x] Saída estruturada
- [x] Feedback claro

### 6. Demonstração de Conceitos
- [x] Assembly manipulation
- [x] Data structures
- [x] Control flow
- [x] Procedure calls
- [x] I/O operations

---

## Dicas de Apresentação

### Para o Professor:
1. **Compile e execute** ao vivo
2. **Demonstre todas as 7 opções** do menu
3. **Mostre o histórico** sendo preenchido
4. **Teste um cenário completo** (viagem + diagnóstico)
5. **Explique a lógica** de cada procedure
6. **Mencione extensões** possíveis (no arquivo EXTENSOES.asm)

### Possíveis Perguntas e Respostas:

**P: Por que usar procedures?**  
R: Para modularizar o código, facilitar manutenção e demonstrar conhecimento de chamadas de função.

**P: Como funciona o histórico?**  
R: É um array de 10 words que armazena códigos de evento. Quando cheio, descarta o evento mais antigo.

**P: Por que limitar RPM em 7500?**  
R: Simula limite de segurança de uma ECU real para proteger o motor de over-rev.

**P: Como seria expandir o projeto?**  
R: O arquivo EXTENSOES.asm contém 9 melhorias prontas para integração (marcha, modo ECO, DTCs, etc).

**P: Quais instruções Assembly você usou?**  
R: MOV, ADD, SUB, CMP, JMP/JE/JL/JG, PUSH/POP, CALL/RET, LOOP, INC, SHR, IN/OUT, HLT.

---

## Arquivos do Projeto

```
AOC/
├── mini_fueltech.asm          # Arquivo principal (programa completo)
├── GUIA_USO.md                # Guia detalhado de uso
├── COMPATIBILIDADE_COMPSIM.md # Troubleshooting e compatibilidade
├── EXTENSOES.asm              # Funcionalidades opcionais
└── TESTES.md                  # Este arquivo (checklist e testes)
```

---

## Próximos Passos

### Fase 1: Adaptação ao CompSim
- [ ] Ajustar `IN/OUT` conforme versão do simulador
- [ ] Testar cada instrução isoladamente
- [ ] Resolver incompatibilidades

### Fase 2: Testes Completos
- [ ] Executar checklist acima
- [ ] Testar casos extremos
- [ ] Validar all scenarios

### Fase 3: Documentação e Apresentação
- [ ] Preparar slides explicativos
- [ ] Documentar lições aprendidas
- [ ] Ensaiar apresentação oral

### Fase 4 (Opcional): Extensões
- [ ] Integrar funcionalidades de EXTENSOES.asm
- [ ] Implementar modo ECO
- [ ] Adicionar sistema de marcha
- [ ] Implementar DTCs

---

**Status Final:** Projeto Completo e Pronto para Testes  
**Últimas Atualizações:** 2026-06-15  
**Versão:** 1.0 - Release Acadêmico
