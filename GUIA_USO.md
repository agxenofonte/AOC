# Mini FuelTech - Guia de Desenvolvimento e Uso

## Visão Geral
Este projeto implementa um simulador de ECU (Electronic Control Unit) automotiva em Assembly, compatível com o simulador CompSim.

## Estrutura do Projeto

### Arquivo Principal: `mini_fueltech.asm`

O código é organizado em seções bem definidas:

#### 1. **Seção DATA** - Variáveis e Dados
- **Sensores**: RPM, TEMP, COMBUSTIVEL, OLEO, BATERIA, KM
- **Configurações**: Limites máximos e mínimos de funcionamento
- **Histórico**: Buffer para armazenar últimos 10 eventos
- **Strings**: Mensagens do programa

#### 2. **Seção CODE** - Lógica Principal

##### Rotinas Principais:
- **START**: Ponto de entrada do programa
- **MenuPrincipal**: Loop interativo do menu
- **InicializarSistema**: Configura valores iniciais

##### Funcionalidades:
- **MostrarPainel**: Exibe estado atual de todos os sensores
- **Acelerar**: Aumenta RPM, temperatura e consome combustível
- **Frear**: Reduz RPM e temperatura gradualmente
- **SimularViagem**: Atualiza quilometragem e combustível baseado na distância
- **Diagnosticar**: Verifica condições críticas
- **MostrarHistorico**: Exibe eventos registrados

##### Rotinas Auxiliares:
- **EscreveString**: Saída de texto
- **EscreveNumero**: Conversão e exibição de números
- **LimparTela**: Limpeza visual
- **RegistrarEvento**: Armazena eventos no histórico

## Fluxo de Execução

```
START
  ↓
InicializarSistema
  ↓
MenuPrincipal (Loop)
  ├─ Exibir Menu
  ├─ Ler Opção (1-7)
  ├─ Executar Opção Correspondente
  └─ Voltar ao Início do Loop
```

## Menu de Opções

1. **Visualizar Painel**: Mostra estado atual de todos os sensores
2. **Acelerar Motor**: Aumenta RPM em 1500, temperatura em 5°C, consome 5% de combustível
3. **Frear/Reduzir RPM**: Diminui RPM em 2000, reduz temperatura em 3°C
4. **Simular Viagem**: Pede distância, atualiza quilometragem e combustível (1 km = 1%)
5. **Executar Diagnóstico**: Verifica condições críticas
6. **Exibir Histórico**: Mostra últimos 10 eventos
7. **Sair**: Encerra o programa

## Sensores Monitorados

| Sensor | Valores | Descrição |
|--------|---------|-----------|
| RPM | 0-7500 | Rotações por minuto do motor |
| TEMP | 20-120°C | Temperatura do motor |
| COMBUSTIVEL | 0-100% | Nível de combustível |
| OLEO | OK/CRÍTICO | Status do óleo |
| BATERIA | V | Tensão da bateria |
| KM | 0-65535 | Quilometragem total |

## Verificações de Diagnóstico

O sistema identifica as seguintes condições críticas:

| Condição | Limite | Alerta |
|----------|--------|--------|
| Superaquecimento | TEMP > 110°C | Motor superaquecido |
| Combustível Baixo | COMB < 10% | Combustível baixo |
| Bateria Fraca | BAT < 11V | Falha elétrica |
| RPM Crítica | RPM > 7500 | Corte de giro |

## Eventos Registrados

O histórico pode registrar os seguintes eventos:

- **1**: Motor ligado
- **2**: Motor desligado
- **3**: RPM alterado
- **4**: Viagem realizada
- **5**: Combustível baixo
- **6**: Superaquecimento detectado
- **7**: Bateria baixa
- **8**: RPM crítica

## Instruções CompSim Utilizadas

Este código usa instruções básicas de Assembly compatíveis com CompSim:

- **MOV**: Transferência de dados
- **ADD/SUB**: Operações aritméticas
- **CMP/JMP/JE/JL/JG/JLE/JGE**: Saltos condicionais
- **PUSH/POP**: Pilha
- **CALL/RET**: Chamadas de função
- **SHR**: Deslocamento de bits (divisão)
- **IN/OUT**: Entrada/Saída
- **HLT**: Parada
- **INC/LOOP**: Iteração
- **DX**: Operações com dígitos

## Como Compilar e Executar

### No CompSim:

1. Abra o CompSim
2. Vá para File → Open
3. Selecione o arquivo `mini_fueltech.asm`
4. Clique em "Assemble" ou pressione F5
5. Clique em "Run" ou pressione F9

### Entrada de Dados:

O programa usa as instruções `IN` e `OUT` para interação:

- **IN AX, 0**: Lê um número inteiro do usuário
- **OUT AX, 1**: Escreve um número na saída
- **OUT AL, 1**: Escreve um caractere na saída

## Estrutura de Dados

### Sensores (Words de 16 bits):
```assembly
RPM      DW 0      ; 0-7500
TEMP     DW 20     ; 20-120
COMBUSTIVEL DW 100 ; 0-100
OLEO     DW 1      ; 1=OK, 0=CRÍTICO
BATERIA  DW 13     ; Volts
KM       DW 0      ; Quilometragem
```

### Histórico (Array de 10 words):
```assembly
HISTORICO DW 0,0,0,0,0,0,0,0,0,0
EVENTO_INDEX DW 0  ; Próximo índice
```

## Exemplos de Uso

### Exemplo 1: Acelerar o Motor
1. Menu → Opção 2 (Acelerar)
2. Sistema aumenta RPM para 1500
3. Temperatura sobe 5°C
4. Combustível desce 5%
5. Evento é registrado

### Exemplo 2: Simular Viagem de 50 km
1. Menu → Opção 4 (Simular Viagem)
2. Insira 50
3. Quilometragem aumenta 50 km
4. Combustível desce 50%
5. Temperatura aumenta ~25°C
6. Evento é registrado

### Exemplo 3: Ver Diagnóstico
1. Menu → Opção 5 (Diagnóstico)
2. Sistema verifica:
   - Temperatura crítica?
   - Combustível baixo?
   - Bateria fraca?
   - RPM elevada?
3. Exibe alertas ou "Sistema: OK"

## Notas Importantes

### Limitações Conhecidas:

1. **Buffer Histórico**: Máximo de 10 eventos. Eventos antigos são descartados quando o buffer está cheio.

2. **Valores de Sensores**: Os valores estão entre 0 e 65535 (limite de word de 16 bits).

3. **Entrada de Dados**: O CompSim pode ter limitações em como aceita entrada do usuário. Verifique a documentação do seu simulador.

4. **Strings**: As strings terminam com byte 0 (NULL terminator).

### Dicas para Extensão:

1. **Adicionar Sensores**: Declare novos `DW` na seção DATA
2. **Novos Eventos**: Adicione códigos de evento e verifique no diagnóstico
3. **Ajustar Cálculos**: Modifique os valores de incremento/decremento nas rotinas
4. **Histórico Expandido**: Aumente o tamanho do array HISTORICO

## Depuração

Se encontrar problemas:

1. **Verifique a sintaxe**: Alguns simuladores são rigorosos com a formatação
2. **Teste incrementalmente**: Execute cada função isoladamente
3. **Monitore os registros**: Use o debugger do CompSim para ver valores em tempo real
4. **Valide valores de entrada**: Garanta que os números inseridos estão no intervalo esperado

## Referências

- CompSim Manual: Consulte a documentação do seu simulador para instruções específicas
- Assembly x86: Este código usa instruções genéricas compatíveis com vários simuladores
- Boas Práticas: Use comentários e nomes significativos para manutenção

---

**Versão**: 1.0  
**Data**: 2026  
**Status**: Projeto Acadêmico - Pronto para Implementação
