# 📑 Índice do Projeto Mini FuelTech

## 🎯 Arquivos Criados

Este projeto contém **5 arquivos principais** organizados por propósito:

---

## 1️⃣ 📄 README.md
**Visão Geral do Projeto**

- [ ] Descrição geral
- [ ] Funcionalidades principais
- [ ] Início rápido (3 passos)
- [ ] Exemplo de uso
- [ ] Troubleshooting básico
- [ ] Status de requisitos

**Quando usar:** Primeira leitura - comece aqui!

---

## 2️⃣ 🔧 mini_fueltech.asm
**Programa Principal em Assembly**

- [ ] Seção DATA (variáveis e strings)
- [ ] Seção CODE (procedures)
- [ ] 8+ funções modulares
- [ ] ~450 linhas de código Assembly
- [ ] Comentários explicativos

**Quando usar:** Para compilar e executar no CompSim

### Principais Procedures:
- `START` - Ponto de entrada
- `MenuPrincipal` - Loop do menu
- `MostrarPainel` - Exibe sensores
- `Acelerar` / `Frear` - Controle de RPM
- `SimularViagem` - Atualiza quilometragem
- `Diagnosticar` - Verificações críticas
- `MostrarHistorico` - Lista eventos
- Rotinas auxiliares (I/O, conversão)

---

## 3️⃣ 📖 GUIA_USO.md
**Documentação Técnica Detalhada**

- [ ] Estrutura do projeto (DATA e CODE)
- [ ] Fluxo de execução
- [ ] Menu completo com explicações
- [ ] Sensores monitorados (tabela)
- [ ] Verificações de diagnóstico
- [ ] Eventos registrados
- [ ] Instruções CompSim utilizadas
- [ ] Compilação e execução
- [ ] Estrutura de dados em detalhes
- [ ] Exemplos de uso (3 cenários)
- [ ] Notas importantes
- [ ] Dicas para extensão

**Quando usar:** Para entender cada função do programa

**Seções Principais:**
1. Visão Geral
2. Estrutura (DATA e CODE)
3. Fluxo de Execução
4. Menu de Opções
5. Sensores Monitorados
6. Verificações de Diagnóstico
7. Eventos Registrados
8. Como Compilar
9. Estrutura de Dados
10. Exemplos de Uso
11. Depuração

---

## 4️⃣ 🔗 COMPATIBILIDADE_COMPSIM.md
**Troubleshooting e Ajustes para CompSim**

- [ ] Instruções suportadas (tabela)
- [ ] Instruções com possíveis variações
- [ ] Problemas comuns e soluções
- [ ] Alternativas para instruções problemáticas
- [ ] Procedimento de teste passo a passo
- [ ] Adaptações por versão do CompSim
- [ ] Conversão para outras sintaxes
- [ ] Versão mínima compatível
- [ ] Recursos de debugging

**Quando usar:** Se encontrar erros de compilação ou execução

**Problemas Cobertos:**
1. DIV não reconhecido
2. Entrada não funciona
3. Strings não aparecem
4. OFFSET não reconhecido
5. Programa muito lento

---

## 5️⃣ ⚡ EXTENSOES.asm
**9 Funcionalidades Adicionais Opcionais**

- [ ] Sistema de Marcha (P/R/N/D)
- [ ] Pressão de Óleo Dinâmica
- [ ] Consumo Variável
- [ ] Sistema de DTCs (Diagnostic Trouble Codes)
- [ ] Velocidade Máxima por Marcha
- [ ] Aquecimento Gradual do Motor
- [ ] Painel Expandido
- [ ] Modo ECO
- [ ] Bateria com Descarga Real

**Quando usar:** Para expandir funcionalidades após teste da versão básica

**Cada extensão inclui:**
- Variáveis necessárias
- Procedimento completo
- Exemplo de integração
- Dicas de implementação

---

## 6️⃣ ✅ TESTES.md
**Checklist de Requisitos e Cenários de Teste**

- [ ] Checklist de requisitos acadêmicos
- [ ] Checklist de funcionalidades
- [ ] Plano de testes em 10 fases
- [ ] 5+ cenários de teste detalhados
- [ ] Casos extremos
- [ ] Pontos de validação para professor
- [ ] Dicas de apresentação
- [ ] FAQs possíveis

**Quando usar:** Para validar se o programa funciona corretamente

**Fases de Teste:**
1. Compilação
2. Menu Principal
3. Opção 1 (Painel)
4. Opção 2 (Acelerar)
5. Opção 3 (Frear)
6. Opção 4 (Viagem)
7. Opção 5 (Diagnóstico)
8. Opção 6 (Histórico)
9. Ciclo Completo
10. Casos Extremos

---

## 🗺️ Mapa de Navegação

```
┌─────────────────────────────────────────┐
│         COMEÇAR AQUI: README.md         │
│  (Visão geral e início rápido)          │
└──────────────────┬──────────────────────┘
                   │
        ┌──────────┴──────────┐
        │                     │
        ▼                     ▼
   ┌─────────────┐      ┌──────────────┐
   │ ENTENDER    │      │ USAR         │
   │ GUIA_USO.md │      │ mini_fueltech│
   │             │      │ .asm         │
   └────────┬────┘      └──────┬───────┘
            │                  │
            │        ┌─────────┘
            │        │
            ▼        ▼
     ┌─────────────────────────┐
     │ TER PROBLEMAS?          │
     │ COMPATIBILIDADE_        │
     │ COMPSIM.md              │
     └────────┬────────────────┘
              │
              ├─ Erro de compilação?
              ├─ IN/OUT não funciona?
              ├─ Strings não aparecem?
              └─ DIV não reconhecido?
              
       ┌──────────────────────────┐
       │ TESTES PASSARAM?         │
       │ VEJA TESTES.md          │
       └────────┬─────────────────┘
                │
         ┌──────┴──────┐
         │             │
         ▼             ▼
      ✅ SIM        ❌ NÃO
      │             │
      └─────┬───────┘
            │
            ▼
     ┌────────────────┐
     │ EXPANDIR?      │
     │ EXTENSOES.asm  │
     └────────────────┘
```

---

## 📋 Guia de Leitura Recomendado

### Para Iniciantes
1. **README.md** (5 min) - Entender o que é
2. **mini_fueltech.asm** (10 min) - Ver o código principal
3. **GUIA_USO.md** (20 min) - Entender cada parte
4. **Testar em CompSim** (15 min) - Executar
5. **TESTES.md** (20 min) - Validar tudo

**Tempo Total: ~70 minutos**

### Para Quem Tem Pressa
1. **README.md** - Visão geral
2. **Compilar mini_fueltech.asm**
3. **Testar as 7 opções**
4. **Pronto! ✅**

**Tempo Total: ~15 minutos**

### Para Apresentação ao Professor
1. **README.md** - Mostrar projeto
2. **Executar programa ao vivo**
3. **TESTES.md** - Validar requisitos
4. **Mencionar EXTENSOES.asm** - Mostrar criatividade

**Tempo Total: ~30 minutos**

---

## 🔍 Procurando Algo Específico?

### "Como executo o programa?"
→ **README.md** - seção "Início Rápido"

### "Como funciona a aceleração?"
→ **GUIA_USO.md** - seção "Aceleração"

### "Tenho erro de compilação"
→ **COMPATIBILIDADE_COMPSIM.md** - seção "Problemas Comuns"

### "Como testo se funciona?"
→ **TESTES.md** - seção "Plano de Testes"

### "Quero adicionar funcionalidades"
→ **EXTENSOES.asm** - 9 exemplos prontos

### "Preciso entender cada linha de código"
→ **mini_fueltech.asm** - comentários detalhados

### "Qual é a estrutura de dados?"
→ **GUIA_USO.md** - seção "Estrutura de Dados"

### "O que cada evento significa?"
→ **GUIA_USO.md** - tabela "Eventos Registrados"

### "Como estou indo com os requisitos?"
→ **TESTES.md** - tabela "Requisitos Atendidos"

### "Quero testar um cenário específico"
→ **TESTES.md** - seção "Exemplos de Uso"

---

## ✨ Resumo Rápido dos Arquivos

| Arquivo | Linhas | Propósito | Leitura |
|---------|--------|----------|---------|
| **mini_fueltech.asm** | ~450 | Código Assembly | 15 min |
| **README.md** | ~300 | Introdução | 5 min |
| **GUIA_USO.md** | ~400 | Documentação | 20 min |
| **COMPATIBILIDADE_COMPSIM.md** | ~600 | Troubleshooting | 15 min (se necessário) |
| **EXTENSOES.asm** | ~350 | Extras opcionais | 10 min (se necessário) |
| **TESTES.md** | ~400 | Validação | 15 min |
| **INDICE.md** | 🔗 você está aqui | Navegação | 5 min |

---

## 🎯 Checklist de Preparação

- [ ] Leia README.md
- [ ] Entenda a estrutura em GUIA_USO.md
- [ ] Abra mini_fueltech.asm no CompSim
- [ ] Compile (Assemble)
- [ ] Execute (Run)
- [ ] Teste as 7 opções do menu
- [ ] Consulte TESTES.md para validação completa
- [ ] Se houver erros, use COMPATIBILIDADE_COMPSIM.md
- [ ] (Opcional) Explore EXTENSOES.asm
- [ ] Pronto para apresentar! 🎉

---

## 📞 Dúvidas Frequentes Rápidas

**P: Por onde começo?**  
R: Comece pelo **README.md**

**P: Como coloco para rodar?**  
R: **README.md** → seção "Início Rápido"

**P: Está com erro?**  
R: Consulte **COMPATIBILIDADE_COMPSIM.md**

**P: Precisa de testes?**  
R: Use **TESTES.md** como checklist

**P: Quer expandir?**  
R: Veja **EXTENSOES.asm**

**P: Precisa documentação?**  
R: Leia **GUIA_USO.md**

---

## 📊 Estrutura Visual do Projeto

```
mini_fueltech/
│
├─ 📘 README.md                    ← COMECE AQUI
│
├─ 🔧 IMPLEMENTAÇÃO
│  ├─ mini_fueltech.asm            (Código Assembly)
│  └─ EXTENSOES.asm                (Extras opcionais)
│
├─ 📚 DOCUMENTAÇÃO
│  ├─ GUIA_USO.md                  (Manual técnico)
│  ├─ COMPATIBILIDADE_COMPSIM.md   (Troubleshooting)
│  └─ INDICE.md                    (Este arquivo)
│
└─ ✅ VALIDAÇÃO
   └─ TESTES.md                   (Checklist e cenários)
```

---

## 🚀 Próximo Passo

**Você está pronto para começar!**

Recomendação de ordem:
1. **README.md** (entender projeto)
2. **mini_fueltech.asm** (ver código)
3. **Testar no CompSim** (executar)
4. **TESTES.md** (validar)

---

## 📝 Versão do Projeto

- **Versão:** 1.0
- **Data:** 2026-06-15
- **Status:** ✅ Completo e Pronto
- **Total de Arquivos:** 7
- **Linhas de Código:** ~450 (Assembly)
- **Linhas de Documentação:** ~2000

---

**Boa sorte com seu projeto! 🎓🚀**

*Para voltar aqui, abra este arquivo: INDICE.md*
