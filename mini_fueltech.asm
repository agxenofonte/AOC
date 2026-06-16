; ============================================================================
; MINI FUELTECH - Simulador de ECU (Electronic Control Unit)
; Projeto Acadêmico - Arquitetura e Organização de Computadores
; Desenvolvido para o simulador CompSim em Assembly
; ============================================================================

; ============================================================================
; SEÇÃO DE DADOS
; ============================================================================
DATA
    ; Sensores e parâmetros do veículo
    RPM DW 0                    ; Rotações por minuto (0-7500)
    TEMP DW 20                  ; Temperatura do motor em °C (20-120)
    COMBUSTIVEL DW 100          ; Nível de combustível em % (0-100)
    OLEO DW 1                   ; Status do óleo: 1=OK, 0=Crítico
    BATERIA DW 13               ; Tensão da bateria em V
    KM DW 0                     ; Quilometragem total
    
    ; Configurações do sistema
    RPM_MIN DW 0                ; RPM mínima (motor desligado)
    RPM_MAX DW 7500             ; RPM máxima de segurança
    TEMP_CRITICA DW 110         ; Temperatura crítica do motor
    COMBUSTIVEL_BAIXO DW 10     ; Nível crítico de combustível (%)
    BATERIA_MIN DW 11           ; Tensão mínima da bateria
    
    ; Variáveis de controle
    MOTOR_LIGADO DW 0           ; Flag: 1=ligado, 0=desligado
    DIAGNOSTICO_ATIVO DW 0      ; Flag para diagnóstico
    
    ; Histórico de eventos (últimos 10 eventos)
    HISTORICO DW 0,0,0,0,0,0,0,0,0,0  ; Buffer para eventos
    EVENTO_INDEX DW 0                  ; Índice do próximo evento
    
    ; Strings para mensagens
    MSG_MENU DB "===== MINI FUELTECH =====", 0
    MSG_OPC1 DB "1. Visualizar painel", 0
    MSG_OPC2 DB "2. Acelerar motor", 0
    MSG_OPC3 DB "3. Frear/reduzir RPM", 0
    MSG_OPC4 DB "4. Simular viagem", 0
    MSG_OPC5 DB "5. Executar diagnóstico", 0
    MSG_OPC6 DB "6. Exibir histórico", 0
    MSG_OPC7 DB "7. Sair", 0
    
    MSG_ENTRADA DB "Digite sua opção: ", 0
    MSG_PAINEL DB "===== PAINEL VEÍCULO =====", 0
    MSG_RPM DB "RPM: ", 0
    MSG_TEMP DB "TEMP: ", 0
    MSG_COMB DB "COMBUSTIVEL: ", 0
    MSG_OLEO DB "OLEO: ", 0
    MSG_BAT DB "BATERIA: ", 0
    MSG_KM DB "KM: ", 0
    MSG_OK DB "OK", 0
    MSG_CRITICO DB "CRÍTICO", 0
    
    MSG_ACELERAR DB "Acelerando motor...", 0
    MSG_FREAR DB "Reduzindo velocidade...", 0
    MSG_VIAGEM DB "Digite a distância (km): ", 0
    MSG_DIAGNOSTICO DB "===== DIAGNÓSTICO =====", 0
    MSG_TUDO_OK DB "Sistema: OK", 0
    MSG_SUPERAQUEC DB "ALERTA: Motor superaquecido!", 0
    MSG_COMB_BAIXO DB "ALERTA: Combustível baixo!", 0
    MSG_BAT_FALHA DB "ALERTA: Falha elétrica!", 0
    MSG_RPM_ALTO DB "ALERTA: Corte de giro ativado!", 0
    
    MSG_HISTORICO DB "===== HISTÓRICO =====", 0
    MSG_VAZIO DB "Nenhum evento registrado", 0
    
    ; Códigos de eventos
    EVENTO_MOTOR_LIGADO EQU 1
    EVENTO_MOTOR_DESLIGADO EQU 2
    EVENTO_RPM_ALTERADO EQU 3
    EVENTO_VIAGEM EQU 4
    EVENTO_COMB_BAIXO EQU 5
    EVENTO_SUPERAQUEC EQU 6
    EVENTO_BATERIA_BAIXA EQU 7
    EVENTO_RPM_CRITICO EQU 8

; ============================================================================
; SEÇÃO DE CÓDIGO
; ============================================================================
CODE
    ; ============================================================================
    ; ROTINA PRINCIPAL
    ; ============================================================================
    START:
        ; Inicializa o programa
        CALL InicializarSistema
        CALL MenuPrincipal
        HLT
    
    ; ============================================================================
    ; InicializarSistema: Configura valores iniciais
    ; ============================================================================
    InicializarSistema:
        PUSH AX
        
        ; Define valores iniciais padrão
        MOV AX, 0
        MOV [RPM], AX
        MOV [MOTOR_LIGADO], AX
        MOV [EVENTO_INDEX], AX
        
        MOV AX, 20
        MOV [TEMP], AX
        
        MOV AX, 100
        MOV [COMBUSTIVEL], AX
        
        MOV AX, 1
        MOV [OLEO], AX
        
        MOV AX, 13
        MOV [BATERIA], AX
        
        MOV AX, 0
        MOV [KM], AX
        
        POP AX
        RET
    
    ; ============================================================================
    ; MenuPrincipal: Loop do menu principal
    ; ============================================================================
    MenuPrincipal:
        PUSH AX
        
    MenuLoop:
        CALL LimparTela
        CALL ExibirMenu
        CALL LerOpcao                   ; Resultado em AX
        
        CMP AX, 1
        JE OpMostrarPainel
        
        CMP AX, 2
        JE OpAcelerar
        
        CMP AX, 3
        JE OpFrear
        
        CMP AX, 4
        JE OpSimularViagem
        
        CMP AX, 5
        JE OpDiagnosticar
        
        CMP AX, 6
        JE OpMostrarHistorico
        
        CMP AX, 7
        JE SairPrograma
        
        ; Opção inválida - volta ao menu
        JMP MenuLoop
    
    OpMostrarPainel:
        CALL MostrarPainel
        CALL PauseExecucao
        JMP MenuLoop
    
    OpAcelerar:
        CALL Acelerar
        CALL PauseExecucao
        JMP MenuLoop
    
    OpFrear:
        CALL Frear
        CALL PauseExecucao
        JMP MenuLoop
    
    OpSimularViagem:
        CALL SimularViagem
        CALL PauseExecucao
        JMP MenuLoop
    
    OpDiagnosticar:
        CALL Diagnosticar
        CALL PauseExecucao
        JMP MenuLoop
    
    OpMostrarHistorico:
        CALL MostrarHistorico
        CALL PauseExecucao
        JMP MenuLoop
    
    SairPrograma:
        CALL LimparTela
        POP AX
        RET
    
    ; ============================================================================
    ; ExibirMenu: Mostra o menu principal
    ; ============================================================================
    ExibirMenu:
        PUSH AX
        
        MOV AX, OFFSET MSG_MENU
        CALL EscreveString
        CALL EscreveQuebra
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_OPC1
        CALL EscreveString
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_OPC2
        CALL EscreveString
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_OPC3
        CALL EscreveString
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_OPC4
        CALL EscreveString
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_OPC5
        CALL EscreveString
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_OPC6
        CALL EscreveString
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_OPC7
        CALL EscreveString
        CALL EscreveQuebra
        CALL EscreveQuebra
        
        MOV AX, OFFSET MSG_ENTRADA
        CALL EscreveString
        
        POP AX
        RET
    
    ; ============================================================================
    ; LerOpcao: Lê entrada do usuário
    ; Retorna em AX a opção digitada
    ; ============================================================================
    LerOpcao:
        IN AX, 0                        ; Lê entrada do usuário
        RET
    
    ; ============================================================================
    ; MostrarPainel: Exibe todos os sensores
    ; ============================================================================
    MostrarPainel:
        PUSH AX
        PUSH BX
        PUSH CX
        
        CALL LimparTela
        
        ; Título do painel
        MOV AX, OFFSET MSG_PAINEL
        CALL EscreveString
        CALL EscreveQuebra
        CALL EscreveQuebra
        
        ; RPM
        MOV AX, OFFSET MSG_RPM
        CALL EscreveString
        MOV AX, [RPM]
        CALL EscreveNumero
        CALL EscreveQuebra
        
        ; Temperatura
        MOV AX, OFFSET MSG_TEMP
        CALL EscreveString
        MOV AX, [TEMP]
        CALL EscreveNumero
        CALL EscreveQuebra
        
        ; Combustível
        MOV AX, OFFSET MSG_COMB
        CALL EscreveString
        MOV AX, [COMBUSTIVEL]
        CALL EscreveNumero
        CALL EscreveQuebra
        
        ; Óleo
        MOV AX, OFFSET MSG_OLEO
        CALL EscreveString
        MOV BX, [OLEO]
        CMP BX, 1
        JE MostraOleoOk
        MOV AX, OFFSET MSG_CRITICO
        JMP MostraOleoFim
    MostraOleoOk:
        MOV AX, OFFSET MSG_OK
    MostraOleoFim:
        CALL EscreveString
        CALL EscreveQuebra
        
        ; Bateria
        MOV AX, OFFSET MSG_BAT
        CALL EscreveString
        MOV AX, [BATERIA]
        CALL EscreveNumero
        CALL EscreveQuebra
        
        ; Quilometragem
        MOV AX, OFFSET MSG_KM
        CALL EscreveString
        MOV AX, [KM]
        CALL EscreveNumero
        CALL EscreveQuebra
        
        POP CX
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; Acelerar: Aumenta RPM, temperatura e consome combustível
    ; ============================================================================
    Acelerar:
        PUSH AX
        PUSH BX
        
        MOV AX, OFFSET MSG_ACELERAR
        CALL EscreveString
        CALL EscreveQuebra
        
        ; Aumenta RPM em 1500 (até o máximo)
        MOV AX, [RPM]
        ADD AX, 1500
        MOV BX, [RPM_MAX]
        CMP AX, BX
        JLE AceleraRPMOk
        MOV AX, BX
    AceleraRPMOk:
        MOV [RPM], AX
        
        ; Aumenta temperatura em 5°C
        MOV AX, [TEMP]
        ADD AX, 5
        MOV BX, 120                     ; Limite máximo de temperatura
        CMP AX, BX
        JLE AceleraTempOk
        MOV AX, BX
    AceleraTempOk:
        MOV [TEMP], AX
        
        ; Consome combustível em 5%
        MOV AX, [COMBUSTIVEL]
        SUB AX, 5
        CMP AX, 0
        JGE AceleraCombOk
        MOV AX, 0
    AceleraCombOk:
        MOV [COMBUSTIVEL], AX
        
        ; Registra evento
        MOV AX, EVENTO_RPM_ALTERADO
        CALL RegistrarEvento
        
        MOV AX, OFFSET MSG_OK
        CALL EscreveString
        CALL EscreveQuebra
        
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; Frear: Reduz RPM gradualmente
    ; ============================================================================
    Frear:
        PUSH AX
        PUSH BX
        
        MOV AX, OFFSET MSG_FREAR
        CALL EscreveString
        CALL EscreveQuebra
        
        ; Reduz RPM em 2000 (até o mínimo)
        MOV AX, [RPM]
        SUB AX, 2000
        CMP AX, 0
        JGE FrearRPMOk
        MOV AX, 0
    FrearRPMOk:
        MOV [RPM], AX
        
        ; Reduz temperatura em 3°C
        MOV AX, [TEMP]
        SUB AX, 3
        CMP AX, 20                      ; Temperatura mínima de 20°C
        JGE FrearTempOk
        MOV AX, 20
    FrearTempOk:
        MOV [TEMP], AX
        
        ; Registra evento
        MOV AX, EVENTO_RPM_ALTERADO
        CALL RegistrarEvento
        
        MOV AX, OFFSET MSG_OK
        CALL EscreveString
        CALL EscreveQuebra
        
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; SimularViagem: Solicita distância, atualiza quilometragem e combustível
    ; ============================================================================
    SimularViagem:
        PUSH AX
        PUSH BX
        PUSH CX
        
        MOV AX, OFFSET MSG_VIAGEM
        CALL EscreveString
        IN AX, 0                        ; Lê distância do usuário
        
        MOV BX, AX                      ; BX agora contém a distância
        
        ; Atualiza quilometragem
        MOV AX, [KM]
        ADD AX, BX
        MOV [KM], AX
        
        ; Calcula consumo: 1 km = 1% de combustível
        MOV AX, [COMBUSTIVEL]
        SUB AX, BX
        CMP AX, 0
        JGE ViagemCombOk
        MOV AX, 0
    ViagemCombOk:
        MOV [COMBUSTIVEL], AX
        
        ; Aumenta temperatura pela distância percorrida
        MOV AX, [TEMP]
        MOV CX, BX
        SHR CX, 1                       ; Divide a distância por 2
        ADD AX, CX
        MOV BX, 120
        CMP AX, BX
        JLE ViagemTempOk
        MOV AX, BX
    ViagemTempOk:
        MOV [TEMP], AX
        
        ; Registra evento
        MOV AX, EVENTO_VIAGEM
        CALL RegistrarEvento
        
        MOV AX, OFFSET MSG_OK
        CALL EscreveString
        CALL EscreveQuebra
        
        POP CX
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; Diagnosticar: Verifica condições críticas do veículo
    ; ============================================================================
    Diagnosticar:
        PUSH AX
        PUSH BX
        
        CALL LimparTela
        
        MOV AX, OFFSET MSG_DIAGNOSTICO
        CALL EscreveString
        CALL EscreveQuebra
        CALL EscreveQuebra
        
        MOV AX, 1                       ; Flag indicando alguma falha encontrada
        
        ; Verifica temperatura
        MOV BX, [TEMP]
        CMP BX, [TEMP_CRITICA]
        JLE DiagTemp
        MOV AX, OFFSET MSG_SUPERAQUEC
        CALL EscreveString
        CALL EscreveQuebra
        MOV AX, EVENTO_SUPERAQUEC
        CALL RegistrarEvento
        MOV AX, 0
        JMP DiagTemp
    DiagTemp:
        
        ; Verifica combustível
        MOV BX, [COMBUSTIVEL]
        CMP BX, [COMBUSTIVEL_BAIXO]
        JGE DiagComb
        MOV AX, OFFSET MSG_COMB_BAIXO
        CALL EscreveString
        CALL EscreveQuebra
        MOV AX, EVENTO_COMB_BAIXO
        CALL RegistrarEvento
        MOV AX, 0
        JMP DiagComb
    DiagComb:
        
        ; Verifica bateria
        MOV BX, [BATERIA]
        CMP BX, [BATERIA_MIN]
        JGE DiagBat
        MOV AX, OFFSET MSG_BAT_FALHA
        CALL EscreveString
        CALL EscreveQuebra
        MOV AX, EVENTO_BATERIA_BAIXA
        CALL RegistrarEvento
        MOV AX, 0
        JMP DiagBat
    DiagBat:
        
        ; Verifica RPM crítica
        MOV BX, [RPM]
        CMP BX, [RPM_MAX]
        JLE DiagRPM
        MOV AX, OFFSET MSG_RPM_ALTO
        CALL EscreveString
        CALL EscreveQuebra
        MOV AX, EVENTO_RPM_CRITICO
        CALL RegistrarEvento
        MOV AX, 0
        JMP DiagRPM
    DiagRPM:
        
        ; Se nenhuma falha foi encontrada
        CMP AX, 0
        JNE DiagFim
        MOV AX, OFFSET MSG_TUDO_OK
        CALL EscreveString
        CALL EscreveQuebra
    
    DiagFim:
        CALL EscreveQuebra
        
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; MostrarHistorico: Exibe os últimos eventos registrados
    ; ============================================================================
    MostrarHistorico:
        PUSH AX
        PUSH BX
        PUSH CX
        
        CALL LimparTela
        
        MOV AX, OFFSET MSG_HISTORICO
        CALL EscreveString
        CALL EscreveQuebra
        CALL EscreveQuebra
        
        MOV BX, [EVENTO_INDEX]
        CMP BX, 0
        JNE HistoricoExibe
        MOV AX, OFFSET MSG_VAZIO
        CALL EscreveString
        CALL EscreveQuebra
        JMP HistoricoFim
    
    HistoricoExibe:
        MOV CX, 0                       ; Contador de eventos exibidos
        MOV AX, OFFSET HISTORICO
    
    HistoricoLoop:
        CMP CX, BX
        JGE HistoricoFim
        
        MOV AX, [HISTORICO + CX*2]      ; Carrega evento (word = 2 bytes)
        CALL EscreveNumero
        CALL EscreveQuebra
        
        INC CX
        JMP HistoricoLoop
    
    HistoricoFim:
        POP CX
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; RegistrarEvento: Registra um evento no histórico
    ; Entrada: AX = código do evento
    ; ============================================================================
    RegistrarEvento:
        PUSH AX
        PUSH BX
        PUSH CX
        
        MOV BX, [EVENTO_INDEX]
        
        ; Verifica se o buffer está cheio (máximo 10 eventos)
        CMP BX, 10
        JL RegistraEventoOk
        
        ; Se cheio, desloca todos os eventos uma posição para trás
        MOV CX, 1
    DeslocaEventos:
        CMP CX, 10
        JGE LimpaDesloca
        MOV AX, [HISTORICO + CX*2]
        MOV [HISTORICO + (CX-1)*2], AX
        INC CX
        JMP DeslocaEventos
    
    LimpaDesloca:
        MOV BX, 9                       ; Índice permanece em 10, mas usa posição 9
        MOV AX, [EVENTO_INDEX]
        DEC AX
        MOV [EVENTO_INDEX], AX
        MOV BX, AX
    
    RegistraEventoOk:
        MOV [HISTORICO + BX*2], AX      ; Armazena o evento
        INC BX
        MOV [EVENTO_INDEX], BX
        
        POP CX
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; ROTINAS AUXILIARES
    ; ============================================================================
    
    ; ============================================================================
    ; EscreveString: Escreve uma string na tela
    ; Entrada: AX = endereço da string (terminada em 0)
    ; ============================================================================
    EscreveString:
        PUSH AX
        PUSH BX
        
        MOV BX, AX
    EscreveStringLoop:
        MOV AL, [BX]
        CMP AL, 0
        JE EscreveStringFim
        OUT AL, 1                       ; Escreve caractere
        INC BX
        JMP EscreveStringLoop
    
    EscreveStringFim:
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; EscreveQuebra: Escreve quebra de linha
    ; ============================================================================
    EscreveQuebra:
        PUSH AX
        MOV AX, 10                      ; Newline character
        OUT AX, 1
        POP AX
        RET
    
    ; ============================================================================
    ; EscreveNumero: Escreve um número decimal na tela
    ; Entrada: AX = número a escrever
    ; ============================================================================
    EscreveNumero:
        PUSH AX
        PUSH BX
        PUSH CX
        PUSH DX
        
        MOV BX, 10
        MOV CX, 0                       ; Contador de dígitos
        
        ; Separa dígitos
    SeparaDig:
        MOV DX, 0
        DIV BX
        PUSH DX                         ; Coloca dígito na pilha
        INC CX
        CMP AX, 0
        JNE SeparaDig
        
        ; Escreve dígitos
    EscreveDig:
        POP DX
        ADD DX, 48                      ; Converte para ASCII ('0' = 48)
        OUT DX, 1
        LOOP EscreveDig
        
        POP DX
        POP CX
        POP BX
        POP AX
        RET
    
    ; ============================================================================
    ; LimparTela: Limpa a tela (com múltiplas quebras de linha)
    ; ============================================================================
    LimparTela:
        PUSH CX
        MOV CX, 30                      ; 30 linhas em branco
    LimpiaTelaLoop:
        CALL EscreveQuebra
        LOOP LimpiaTelaLoop
        POP CX
        RET
    
    ; ============================================================================
    ; PauseExecucao: Pausa para o usuário ver o resultado
    ; ============================================================================
    PauseExecucao:
        PUSH AX
        MOV AX, OFFSET MSG_ENTRADA
        CALL EscreveString
        IN AX, 0                        ; Aguarda entrada
        POP AX
        RET

END START
