; ============================================================================
; EXTENSÕES E MELHORIAS OPCIONAIS - Mini FuelTech
; ============================================================================
; Este arquivo contém exemplos de funcionalidades adicionais que você
; pode integrar ao projeto principal.
; ============================================================================

; ============================================================================
; EXTENSÃO 1: SISTEMA DE MARCHA (Gear System)
; ============================================================================
; Adicione na seção DATA:
;   MARCHA DW 0          ; 0=P (Park), 1=R (Reverse), 2=N (Neutral), 3=D (Drive)
;   VELOCIDADE DW 0      ; Velocidade em km/h
;   CONSUMO_BASE DW 8    ; Consumo base (km/l)

; Procedure para mudar de marcha:
MudarMarcha:
    PUSH AX
    PUSH BX
    
    ; Entrada: AX = nova marcha
    ; Validação: 0-3
    CMP AX, 3
    JG MudaMarchaInvalida
    
    CMP AX, 0
    JL MudaMarchaInvalida
    
    ; Se RPM > 0, não pode fazer P ou R
    MOV BX, [RPM]
    CMP BX, 500
    JLE MudaMarchaOk
    
    CMP AX, 0                       ; P
    JE MudaMarchaInvalida
    CMP AX, 1                       ; R
    JE MudaMarchaInvalida
    
MudaMarchaOk:
    MOV [MARCHA], AX
    MOV AX, OFFSET MSG_OK
    CALL EscreveString
    CALL EscreveQuebra
    JMP MudaMarchaFim
    
MudaMarchaInvalida:
    MOV AX, OFFSET MSG_ERRO
    CALL EscreveString
    CALL EscreveQuebra

MudaMarchaFim:
    POP BX
    POP AX
    RET

; ============================================================================
; EXTENSÃO 2: SISTEMA DE PRESSÃO DE ÓLEO COM MONITORAMENTO DINÂMICO
; ============================================================================
; Adicione na seção DATA:
;   PRESSAO_OLEO DW 50   ; PSI (0-100)

; Procedure para calcular pressão de óleo baseada em RPM:
CalculaPressaoOleo:
    PUSH AX
    PUSH BX
    PUSH CX
    
    MOV AX, [RPM]
    
    ; Pressão = (RPM / 100) + 20
    MOV BX, 100
    MOV CX, 0
    DIV BX
    ADD AX, 20
    
    ; Verifica limite máximo (100 PSI)
    CMP AX, 100
    JLE PressaoOk
    MOV AX, 100
    
PressaoOk:
    MOV [PRESSAO_OLEO], AX
    
    ; Se pressão < 30, marca óleo como crítico
    CMP AX, 30
    JGE PressaoOleo:
    MOV AX, 0
    MOV [OLEO], AX
    JMP PressaoOleoFim
    
PressaoOleo:
    MOV AX, 1
    MOV [OLEO], AX
    
PressaoOleoFim:
    POP CX
    POP BX
    POP AX
    RET

; ============================================================================
; EXTENSÃO 3: CONSUMO DE COMBUSTÍVEL VARIÁVEL
; ============================================================================
; Consumo varia com RPM e velocidade

CalculaConsumo:
    PUSH AX
    PUSH BX
    PUSH CX
    
    ; Consumo base
    MOV AX, [COMBUSTIVEL]
    
    ; Se RPM > 6000, consumo aumenta 50%
    MOV BX, [RPM]
    CMP BX, 6000
    JLE ConsumoNormal
    
    ; Consome 50% a mais
    MOV CX, AX
    SHR CX, 1                       ; Divide por 2
    ADD AX, CX
    
ConsumoNormal:
    ; Se RPM < 1000, consumo mínimo
    CMP BX, 1000
    JGE ConsumoFim
    
    MOV AX, 1                       ; Consome apenas 1% por iteração
    
ConsumoFim:
    SUB [COMBUSTIVEL], AX
    CMP [COMBUSTIVEL], 0
    JGE ConsumoOk
    MOV [COMBUSTIVEL], 0
    
ConsumoOk:
    POP CX
    POP BX
    POP AX
    RET

; ============================================================================
; EXTENSÃO 4: SISTEMA DE LIMP DE FALHAS (DTC - Diagnostic Trouble Code)
; ============================================================================
; Adicione na seção DATA:
;   DTC_REGISTRO DW 0,0,0,0,0   ; Array para 5 DTCs
;   DTC_COUNT DW 0              ; Número de DTCs ativos

; Procedure para registrar DTC:
RegistraDTC:
    PUSH AX
    PUSH BX
    
    ; Entrada: AX = código DTC
    MOV BX, [DTC_COUNT]
    CMP BX, 5
    JGE RegistraDTCFim
    
    MOV [DTC_REGISTRO + BX*2], AX
    INC BX
    MOV [DTC_COUNT], BX
    
RegistraDTCFim:
    POP BX
    POP AX
    RET

; Procedure para limpar DTCs:
LimpaDTC:
    PUSH AX
    PUSH BX
    PUSH CX
    
    MOV CX, 0
    MOV BX, 5
    
LimpaDTCLoop:
    MOV [DTC_REGISTRO + CX*2], 0
    INC CX
    CMP CX, BX
    JL LimpaDTCLoop
    
    MOV [DTC_COUNT], 0
    
    POP CX
    POP BX
    POP AX
    RET

; ============================================================================
; EXTENSÃO 5: VELOCIDADE MÁXIMA POR MARCHA
; ============================================================================
; Tabela de velocidades máximas por marcha:
;   P/N: 0 km/h
;   R:   30 km/h
;   D:   180 km/h

CalculaVelocidade:
    PUSH AX
    PUSH BX
    
    ; Velocidade = (RPM / 50) * multiplicador_marcha
    MOV AX, [RPM]
    MOV BX, 50
    MOV CX, 0
    DIV BX
    
    MOV BX, [MARCHA]
    
    CMP BX, 0
    JE VelParked
    CMP BX, 1
    JE VelReverse
    CMP BX, 2
    JE VelNeutral
    ; BX = 3 (Drive)
    MOV BX, 10
    MUL BX
    MOV [VELOCIDADE], AX
    JMP VelFim
    
VelReverse:
    MOV BX, 5
    MUL BX
    CMP AX, 30
    JLE VelRevOk
    MOV AX, 30
VelRevOk:
    MOV [VELOCIDADE], AX
    JMP VelFim
    
VelParked:
VelNeutral:
    MOV [VELOCIDADE], 0
    
VelFim:
    POP BX
    POP AX
    RET

; ============================================================================
; EXTENSÃO 6: SISTEMA DE AQUECIMENTO DO MOTOR
; ============================================================================
; O motor leva tempo para esquentar desde 20°C até temperatura normal

TemperaturaAmbiente:
    PUSH AX
    PUSH BX
    PUSH CX
    
    ; Simula aquecimento gradual
    MOV AX, [TEMP]
    MOV BX, [RPM]
    
    ; Se RPM > 1000, motor esquenta
    CMP BX, 1000
    JLE TempResfria
    
    ; Adiciona calor baseado em RPM
    MOV CX, BX
    SHR CX, 8                       ; Divide RPM por 256
    ADD AX, CX
    
    ; Limite máximo de 120°C
    CMP AX, 120
    JLE TempOk
    MOV AX, 120
    JMP TempOk
    
TempResfria:
    ; Se RPM < 1000, temperatura cai
    SUB AX, 1
    CMP AX, 20
    JGE TempOk
    MOV AX, 20
    
TempOk:
    MOV [TEMP], AX
    
    POP CX
    POP BX
    POP AX
    RET

; ============================================================================
; EXTENSÃO 7: DADOS ADICIONAIS NO PAINEL
; ============================================================================
; Procedure para mostrar painel expandido:

MostrarPainelExpandido:
    PUSH AX
    
    ; Chamada ao MostrarPainel original
    CALL MostrarPainel
    
    CALL EscreveQuebra
    
    ; Marcha
    MOV AX, OFFSET MSG_MARCHA
    CALL EscreveString
    MOV AX, [MARCHA]
    CMP AX, 0
    JE ExibeMarchaP
    CMP AX, 1
    JE ExibeMarchaR
    CMP AX, 2
    JE ExibeMarcharN
    MOV AX, OFFSET MSG_MARCHA_D
    JMP ExibeMarchaFim
ExibeMarchaP:
    MOV AX, OFFSET MSG_MARCHA_P
    JMP ExibeMarchaFim
ExibeMarchaR:
    MOV AX, OFFSET MSG_MARCHA_R
    JMP ExibeMarchaFim
ExibeMarcharN:
    MOV AX, OFFSET MSG_MARCHA_N
ExibeMarchaFim:
    CALL EscreveString
    CALL EscreveQuebra
    
    ; Velocidade
    MOV AX, OFFSET MSG_VELOCIDADE
    CALL EscreveString
    MOV AX, [VELOCIDADE]
    CALL EscreveNumero
    CALL EscreveQuebra
    
    ; Pressão de Óleo
    MOV AX, OFFSET MSG_PRESSAO
    CALL EscreveString
    MOV AX, [PRESSAO_OLEO]
    CALL EscreveNumero
    CALL EscreveQuebra
    
    POP AX
    RET

; ============================================================================
; EXTENSÃO 8: MODO ECO (Economia de Combustível)
; ============================================================================
; Adicione na seção DATA:
;   MODO_ECO DW 0       ; 0=Normal, 1=Eco

AtivarModoEco:
    MOV [MODO_ECO], 1
    MOV AX, OFFSET MSG_ECO_ATIVADO
    CALL EscreveString
    CALL EscreveQuebra
    RET

DesativarModoEco:
    MOV [MODO_ECO], 0
    MOV AX, OFFSET MSG_ECO_DESATIVADO
    CALL EscreveString
    CALL EscreveQuebra
    RET

AcelerarComEco:
    PUSH AX
    PUSH BX
    
    MOV AX, OFFSET MSG_ACELERAR
    CALL EscreveString
    CALL EscreveQuebra
    
    ; Aumenta RPM em 1000 (em vez de 1500)
    MOV AX, [RPM]
    ADD AX, 1000
    MOV BX, [RPM_MAX]
    CMP AX, BX
    JLE AceleraEcoRPMOk
    MOV AX, BX
AceleraEcoRPMOk:
    MOV [RPM], AX
    
    ; Aumenta temperatura em 2°C (em vez de 5°C)
    MOV AX, [TEMP]
    ADD AX, 2
    MOV BX, 120
    CMP AX, BX
    JLE AceleraEcoTempOk
    MOV AX, BX
AceleraEcoTempOk:
    MOV [TEMP], AX
    
    ; Consome combustível em 2% (em vez de 5%)
    MOV AX, [COMBUSTIVEL]
    SUB AX, 2
    CMP AX, 0
    JGE AceleraEcoCombOk
    MOV AX, 0
AceleraEcoCombOk:
    MOV [COMBUSTIVEL], AX
    
    MOV AX, OFFSET MSG_OK
    CALL EscreveString
    CALL EscreveQuebra
    
    POP BX
    POP AX
    RET

; ============================================================================
; EXTENSÃO 9: VERIFICAÇÃO DE BATERIA COM DESCARGA
; ============================================================================

AtualizaBateria:
    PUSH AX
    PUSH BX
    
    MOV AX, [BATERIA]
    MOV BX, [RPM]
    
    ; Se motor está desligado (RPM baixo), bateria descarrega
    CMP BX, 500
    JGE BateriaCarrega
    
    ; Descarrega 0.1V por iteração
    SUB AX, 1
    CMP AX, 10
    JGE BateriaOk
    MOV AX, 10
    JMP BateriaOk
    
BateriaCarrega:
    ; Carrega 0.05V por iteração
    ADD AX, 0
    CMP AX, 14
    JLE BateriaOk
    MOV AX, 14
    
BateriaOk:
    MOV [BATERIA], AX
    
    POP BX
    POP AX
    RET

; ============================================================================
; STRINGS ADICIONAIS PARA EXTENSÕES
; ============================================================================

MSG_MARCHA DB "MARCHA: ", 0
MSG_MARCHA_P DB "P", 0
MSG_MARCHA_R DB "R", 0
MSG_MARCHA_N DB "N", 0
MSG_MARCHA_D DB "D", 0

MSG_VELOCIDADE DB "VELOCIDADE: ", 0

MSG_PRESSAO DB "PRESSAO OLEO: ", 0

MSG_ECO_ATIVADO DB "Modo ECO ativado", 0
MSG_ECO_DESATIVADO DB "Modo ECO desativado", 0

MSG_ERRO DB "ERRO: Operacao invalida", 0

; ============================================================================
; DICAS DE INTEGRAÇÃO
; ============================================================================

; Para adicionar estas extensões ao projeto principal:
; 
; 1. Copie as declarações DATA necessárias para a seção DATA do arquivo principal
; 
; 2. Integre as procedures:
;    - Chame AtualizaBateria() em cada iteração do menu
;    - Chame CalculaPressaoOleo() após mudanças de RPM
;    - Chame TemperaturaAmbiente() periodicamente
;    - Chame CalculaVelocidade() após Acelerar/Frear
;
; 3. Expanda o menu para incluir novas opções:
;    8. Ativar Modo ECO
;    9. Mudar de Marcha
;    10. Ver DTCs (Diagnostic Trouble Codes)
;
; 4. Atualize o Diagnosticar() para usar DTCs
;
; 5. Teste cada extensão isoladamente antes de integrar

END
