# Mini FuelTech 🚗⚙️

## Simulador de ECU em Assembly para CompSim

Um projeto acadêmico completo que implementa um simulador simplificado de ECU (Electronic Control Unit) automotiva em linguagem Assembly, compatível com o simulador CompSim.

---

## 📋 Visão Geral

**Mini FuelTech** é uma aplicação educacional que demonstra conceitos fundamentais de Arquitetura e Organização de Computadores através de:

- ✅ Manipulação de dados e estruturas
- ✅ Controle de fluxo (condicionais, loops, funções)
- ✅ Interação usuário-computador (entrada/saída)
- ✅ Soluções criativas em Assembly

O projeto simula o funcionamento básico de uma ECU monitorando sensores veiculares como RPM, temperatura, combustível, bateria, etc.

---

## 🎯 Funcionalidades Principais

### 6 Sensores Monitorados
- **RPM**: 0 a 7500 rotações/minuto
- **Temperatura**: 20 a 120°C
- **Combustível**: 0 a 100%
- **Óleo**: OK ou CRÍTICO
- **Bateria**: 10 a 14V
- **Quilometragem**: Total acumulado

### 7 Operações do Menu
1. 📊 **Visualizar Painel** - Status de todos os sensores
2. 🚀 **Acelerar Motor** - Aumenta RPM e temperatura
3. 🛑 **Frear** - Reduz velocidade gradualmente
4. 🛣️ **Simular Viagem** - Atualiza KM e combustível
5. 🔍 **Diagnóstico** - Verifica condições críticas
6. 📜 **Histórico** - Últimos 10 eventos
7. 🚪 **Sair** - Encerra o programa

### 4 Verificações de Diagnóstico
- Temperatura > 110°C → ⚠️ Motor superaquecido
- Combustível < 10% → ⚠️ Combustível baixo
- Bateria < 11V → ⚠️ Falha elétrica
- RPM > 7500 → ⚠️ Corte de giro

---

## 📁 Estrutura do Projeto

```
AOC/
├── 📄 README.md                    ← Você está aqui
├── 🔧 mini_fueltech.asm            ← Programa principal
├── 📖 GUIA_USO.md                  ← Como usar e estrutura
├── 🔗 COMPATIBILIDADE_COMPSIM.md   ← Troubleshooting
├── ⚡ EXTENSOES.asm                ← 9 funcionalidades extras
└── ✅ TESTES.md                    ← Checklist e cenários de teste
```

---

## 🚀 Início Rápido

### 1️⃣ Abrir no CompSim
```
1. Abra o CompSim
2. File → Open → mini_fueltech.asm
3. Clique em "Assemble" (ou F5)
4. Clique em "Run" (ou F9)
```

### 2️⃣ Usar o Programa
```
Menu Principal:
Digite 1: Visualizar painel
Digite 2: Acelerar
Digite 3: Frear
Digite 4: Simular viagem (depois digite distância)
Digite 5: Diagnóstico
Digite 6: Ver histórico
Digite 7: Sair
```

### 3️⃣ Cenário de Teste
```
1. Digite 1 → Vê painel inicial
2. Digite 2 → Acelera motor
3. Digite 1 → Vê mudanças em RPM, TEMP, COMBUSTIVEL
4. Digite 4 → Simula 30 km de viagem
5. Digite 5 → Executa diagnóstico
6. Digite 6 → Vê histórico de eventos
```

---

## 📚 Documentação

### Para Iniciar
- [GUIA_USO.md](GUIA_USO.md) - Explicação detalhada de cada função

### Para Problemas
- [COMPATIBILIDADE_COMPSIM.md](COMPATIBILIDADE_COMPSIM.md) - Soluções para erros comuns

### Para Testes
- [TESTES.md](TESTES.md) - Checklist completo e cenários

### Para Expandir
- [EXTENSOES.asm](EXTENSOES.asm) - 9 recursos adicionais prontos

---

## 💡 Exemplo de Uso

### Cenário: Viagem de 50 km

**Antes:**
```
RPM: 0         COMBUSTIVEL: 100
TEMP: 20       KM: 0
OLEO: OK       BATERIA: 13
```

**Ações:**
```
1. Menu → 2 (Acelerar)
   └─ RPM: 1500, TEMP: 25, COMBUSTIVEL: 95

2. Menu → 4 (Viagem) → digitar 50
   └─ KM: 50, COMBUSTIVEL: 45

3. Menu → 5 (Diagnóstico)
   └─ "Sistema: OK"
```

**Depois:**
```
RPM: 1500      COMBUSTIVEL: 45
TEMP: 25       KM: 50
OLEO: OK       BATERIA: 13
```

---

## 🔧 Características Técnicas

### Instruções Assembly Utilizadas
```
MOV ADD SUB CMP JMP JE JL JG JLE JGE
PUSH POP CALL RET INC LOOP SHR IN OUT HLT
```

### Estrutura de Dados
- **6 Words** para sensores
- **1 Array** de 10 words para histórico
- **20+ Strings** para mensagens
- **8+ Procedures** modulares

### Compatibilidade
- ✅ CompSim (versão padrão)
- ⚠️ Testar com sua versão específica
- 📖 Ver [COMPATIBILIDADE_COMPSIM.md](COMPATIBILIDADE_COMPSIM.md) para ajustes

---

## 🎓 Aprendizados Acadêmicos

Este projeto demonstra:

### 1. Estruturas de Dados
- Arrays (histórico de eventos)
- Words (16 bits)
- Limites e validações

### 2. Controle de Fluxo
- Condicionais complexas (CMP/JE/JL)
- Loops aninhados
- Chamadas de função

### 3. Boas Práticas
- Código modular com procedures
- Nomes significativos
- Comentários detalhados

### 4. Criatividade
- Simulação realista de sensores
- Relacionamento entre variáveis
- Sistema de eventos inteligente

---

## ⚙️ Fluxo de Execução

```
START
  ↓
Inicializar Sistema
  ↓
─────────────────────────
│   MENU PRINCIPAL       │
│  (Loop Infinito)       │
├─────────────────────────
│ 1. Ver Painel         │
│ 2. Acelerar           │
│ 3. Frear              │
│ 4. Viagem             │
│ 5. Diagnóstico        │
│ 6. Histórico          │
│ 7. Sair (HLT)         │
─────────────────────────
```

---

## 🐛 Solução de Problemas

### Problema: "Programa não inicia"
**Solução:** Verifique se o compilador reconhece OFFSET. Veja [COMPATIBILIDADE_COMPSIM.md](COMPATIBILIDADE_COMPSIM.md)

### Problema: "Entrada não funciona"
**Solução:** Verifique as portas IN/OUT (0 ou 1). Consulte seção "IN/OUT" na documentação

### Problema: "Strings não aparecem"
**Solução:** Garantir que strings terminam em 0. Ver exemplo em [GUIA_USO.md](GUIA_USO.md)

### Para Mais Ajuda
👉 Consulte [COMPATIBILIDADE_COMPSIM.md](COMPATIBILIDADE_COMPSIM.md)

---

## 🚀 Próximas Melhorias (Opcionais)

No arquivo [EXTENSOES.asm](EXTENSOES.asm) você encontrará:

1. Sistema de Marcha (P/R/N/D)
2. Velocidade Dinâmica
3. Pressão de Óleo
4. Consumo Variável
5. Modo ECO
6. Sistema de DTCs
7. Histórico de Descarga de Bateria
8. Painel Expandido
9. E mais!

---

## 📊 Requisitos do Projeto Atendidos

| Requisito | Status | Localização |
|-----------|--------|-------------|
| Manipulação de Dados | ✅ | mini_fueltech.asm (DATA) |
| Estruturas de Controle | ✅ | Procedures e MenuPrincipal |
| Criatividade | ✅ | Sistema de Diagnóstico e Histórico |
| Interação I/O | ✅ | IN/OUT e Menu |
| 6 Sensores | ✅ | RPM, TEMP, COMB, OLEO, BAT, KM |
| Menu com 7 Opções | ✅ | MenuPrincipal |
| Painel | ✅ | MostrarPainel |
| Diagnóstico | ✅ | Diagnosticar |
| Histórico | ✅ | MostrarHistorico + RegistrarEvento |

---

## 📝 Notas Importantes

### Antes de Executar
- [ ] Verifique a versão do CompSim
- [ ] Teste sintaxe específica do seu simulador
- [ ] Ajuste portas IN/OUT se necessário (ver guia)

### Durante Apresentação
- [ ] Execute todas as 7 opções do menu
- [ ] Mostre o histórico sendo preenchido
- [ ] Demonstre um cenário completo
- [ ] Explique a modularização do código

### Possíveis Extensões
- Adicionar mais sensores
- Implementar modo ECU (turbo)
- Sistema de logs em memória
- Integração com arquivos

---

## 📞 Suporte

Se encontrar problemas:

1. **Leia primeiro:** [COMPATIBILIDADE_COMPSIM.md](COMPATIBILIDADE_COMPSIM.md)
2. **Execute testes:** [TESTES.md](TESTES.md)
3. **Estude o código:** [GUIA_USO.md](GUIA_USO.md)
4. **Veja exemplos:** [EXTENSOES.asm](EXTENSOES.asm)

---

## 📄 Licença

Projeto acadêmico - Livre para uso educacional

---

## 👨‍🎓 Autor

Desenvolvido para disciplina de Arquitetura e Organização de Computadores

**Data:** 2026  
**Versão:** 1.0  
**Status:** ✅ Pronto para Apresentação

---

## 🎯 Comece Aqui

1. Abra `mini_fueltech.asm` no CompSim
2. Compile e execute
3. Teste todas as 7 opções
4. Consulte `TESTES.md` para validação completa
5. Leia `GUIA_USO.md` para entender a lógica

**Boa sorte! 🚀**
