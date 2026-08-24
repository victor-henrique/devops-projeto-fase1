# Projeto DevOps - Fase 1: Configuração e Automação Inicial

Repositório dedicado à entrega da **Fase 1** da disciplina de DevOps na Prática. O objetivo desta etapa é estabelecer o versionamento de código, estruturar a esteira de Integração Contínua (CI), containerizar a aplicação e declarar os scripts de Infraestrutura como Código (IaC).

---

##  Objetivos do Projeto
- Implementar controle de versão com Git e GitHub.
- Configurar automação de testes unitários e validações contínuas a cada commit/pull request.
- Empacotar a aplicação em contêineres imutáveis utilizando Docker.
- Especificar o provisionamento de recursos de nuvem (AWS) de forma declarativa via Terraform.

---

##  Tecnologias e Ferramentas
- **Linguagem & Backend:** Python 3.9 / Flask
- **Testes Automatizados:** Pytest
- **Containerização:** Docker
- **Pipeline CI:** GitHub Actions
- **Infraestrutura como Código (IaC):** Terraform
- **Cloud Provider:** Amazon Web Services (AWS)

---

##  Estrutura do Diretório

```text
devops-projeto-fase1/
├── .github/
│   └── workflows/
│       └── ci.yml          # Definição do Pipeline de CI (GitHub Actions)
├── app/
│   ├── app.py              # Código-fonte da aplicação (API Flask)
│   ├── Dockerfile          # Especificação da imagem Docker
│   └── requirements.txt    # Dependências do projeto (Flask, Pytest)
├── terraform/
│   └── main.tf             # Scripts de provisionamento IaC (AWS)
├── tests/
│   └── test_app.py         # Testes unitários com Pytest
└── README.md               # Documentação técnica do projeto