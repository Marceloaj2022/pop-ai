# POP AI - Inteligência Operacional

Transforme procedimentos obsoletos e rascunhos em conhecimento vivo com Inteligência Artificial, pronto para NotebookLM e podcasts de treinamento.

---

## 1. Visão Geral do Projeto

O **POP AI** é um sistema completo (Full Stack) desenvolvido para modernizar e gerenciar Procedimentos Operacionais Padrão (POPs) industriais, comerciais e administrativos.

- **Frontend:** Desenvolvido em **Flutter** para oferecer uma experiência rica, responsiva e com suporte a micro-animações, design de vidro (glassmorphism), modo escuro automático por padrão (Regra 3) e simulação de inquilinos.
- **Backend:** Desenvolvido em **Python (FastAPI)** integrado com a API do Google Gemini para realizar OCR multimodal em imagens/PDFs e auditorias automáticas de clareza e segurança (EPIs).
- **Protocolo WebMCP:** O backend implementa nativamente o Model Context Protocol (MCP) adaptado à Web, declarando explicitamente suas capacidades operacionais para que agentes autônomos de IA possam navegar e operar a aplicação diretamente (Regra 2).
- **Multi-Tenant:** Suporta isolamento de dados com base no cabeçalho HTTP `x-tenant-id` (Regra 9).

---

## 2. Estrutura do Workspace

```
b:\NOVA\DESENVOLVIMENTO\POP AI\
├── backend/                  # API REST & Servidor WebMCP em Python
│   ├── app/
│   │   ├── api/endpoints/    # Rotas de POPs e IA
│   │   ├── core/             # Configurações globais e API keys
│   │   ├── db/               # Sessão e schemas SQLModel
│   │   └── main.py           # Ponto de entrada do FastAPI
│   └── requirements.txt      # Dependências Python
│
├── frontend/                 # Interface Multiplataforma em Flutter
│   ├── lib/
│   │   ├── core/             # Configurações de API e temas
│   │   ├── models/           # Classes de serialização de dados
│   │   ├── providers/        # Estado reativo da aplicação (Provider)
│   │   ├── widgets/          # Widgets reutilizáveis (GlassCard, CustomButton)
│   │   └── screens/          # Telas (Landing, Dashboard, Formulários, Biblioteca)
│   └── pubspec.yaml          # Dependências Flutter
│
├── CODIGO BASE/              # Protótipo original em React (Mantido para referência)
└── PROJETO.md                # Esta documentação
```

---

## 3. Principais Funcionalidades Implementadas

1. **OCR Multimodal por IA:** Faça upload de imagens de quadros, anotações ou manuais antigos em PDF e a IA extrairá a estrutura do processo e preencherá o formulário automaticamente.
2. **Revisor de Conformidade Operacional:** A IA varre o rascunho identificando riscos e sugerindo correções ortográficas e adições de EPIs cruciais. O usuário pode aceitar a melhoria com apenas um clique.
3. **Integração com NotebookLM:** Gera uma base estruturada ideal para importar no NotebookLM do Google para criar podcasts sintéticos de treinamento por voz para novos colaboradores.
4. **Painel de Apresentação (Pitch):** Slides integrados explicando o retorno sobre investimento (ROI) da adoção da padronização e segurança operacional na empresa.
5. **Configurações Globais:** Alternância dinâmica de cores (Dark/Light mode) e modificação em tempo real do Tenant ativo.

---

## 4. Diferenciais Tecnológicos

- **Structured Outputs no Gemini:** O backend usa a nova SDK `google-genai` para forçar respostas estruturadas em JSON a partir de Schemas Pydantic, garantindo 100% de estabilidade de dados.
- **Isolamento Multi-Tenant:** Filtro de banco de dados e persistência isolada por cabeçalho `x-tenant-id` ou parâmetro de simulação.
- **Agent-Ready (WebMCP):** APIs declaradas no formato do MCP, facilitando integrações com ferramentas de agentes.
