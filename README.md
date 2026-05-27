<h1 align="center">Casa Ruptura — Sistema de Gestão</h1>

<p align="center">
Sistema interno de gestão para o Casa Ruptura, studio de tatuagem e piercing em Porto Alegre/RS.
<br />
Desenvolvido como projeto real de portfólio.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB" />
  <img src="https://img.shields.io/badge/Vite-646CFF?style=for-the-badge&logo=vite&logoColor=white" />
  <img src="https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=node.js&logoColor=white" />
  <img src="https://img.shields.io/badge/Express-000000?style=for-the-badge&logo=express&logoColor=white" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white" />
  <img src="https://img.shields.io/badge/Prisma-2D3748?style=for-the-badge&logo=prisma&logoColor=white" />
  <img src="https://img.shields.io/badge/Tailwind_CSS-38B2AC?style=for-the-badge&logo=tailwind-css&logoColor=white" />
  <img src="https://img.shields.io/badge/shadcn/ui-000000?style=for-the-badge" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Status-Em_Desenvolvimento-F59E0B?style=for-the-badge" />
</p>

---

# 📖 Sobre o projeto

O Casa Ruptura precisava centralizar processos que antes eram feitos manualmente ou em planilhas, como:

- controle de agendamentos
- cálculo de comissão
- histórico de clientes
- repasses financeiros
- gerenciamento de profissionais residentes e guests

O sistema foi desenvolvido para organizar a operação interna do studio, automatizar regras financeiras e facilitar o gerenciamento diário.

---

# 🚀 Tecnologias

## Frontend

- React
- Vite
- TailwindCSS
- shadcn/ui
- React Query
- Axios
- React Router DOM

## Backend

- Node.js
- Express
- Prisma ORM
- PostgreSQL
- JWT Authentication
- bcrypt

## Deploy

- Railway
- PostgreSQL hospedado no Railway

---

# ✨ Funcionalidades

- 🗓️ Agendamentos com cálculo automático de comissão
- 👥 Cadastro de clientes com histórico completo
- 💰 Controle financeiro com repasses e extrato
- 🔐 Autenticação por perfil: Admin, Residente e Guest
- 🌙 Interface em dark/light mode

---

# 👤 Perfis de usuário

| Perfil | Acesso | Regra financeira |
|---|---|---|
| **Admin** | Total | — |
| **Residente** | Próprios agendamentos | % do valor (configurável) ou aluguel fixo mensal |
| **Guest** | Próprios agendamentos | % do valor (configurável) |

---

# 📌 Tipos de agendamento

- **Padrão** — Tatuagem ou Piercing com regra do profissional
- **Troca entre Residentes** — Base R$ 200, studio retém 30%
- **Procedimento Rápido** — Valor customizado (~R$ 20–25)

---

# 📋 Regras de Negócio

## Residentes

- Comissão configurável individualmente
- Possibilidade de trabalhar com:
  - porcentagem sobre procedimentos
  - aluguel mensal fixo

## Guests

- Comissão baseada em porcentagem configurável
- Acesso apenas aos próprios agendamentos

## Troca entre residentes

- Valor base fixo: R$ 200
- Studio retém 30% do valor

## Procedimentos rápidos

- Valor customizado
- Fluxo simplificado para encaixes rápidos

---

# 🏗️ Arquitetura

## Frontend

- React + Vite
- React Query para cache e sincronização de dados
- Context API para autenticação
- TailwindCSS + shadcn/ui para interface
- Estrutura baseada em componentes reutilizáveis

## Backend

- API REST com Express
- Prisma ORM para acesso ao banco
- JWT Authentication
- Separação em camadas:
  - routes
  - controllers
  - services
  - middlewares
  - utils

---

# 🔐 Segurança

- Autenticação via JWT
- Rotas protegidas por middleware
- Controle de acesso baseado em perfil (RBAC)
- Hash de senha utilizando bcrypt

---

# 📂 Estrutura do projeto

```txt
casa-ruptura/
├── client/                 # React + Vite + Tailwind + shadcn
│   └── src/
│       ├── pages/          # Telas da aplicação
│       ├── components/     # Componentes reutilizáveis
│       ├── services/       # Chamadas à API
│       ├── hooks/          # React Query + custom hooks
│       └── contexts/       # AuthContext
└── server/                 # Node.js + Express + Prisma
    ├── prisma/
    │   └── schema.prisma   # Definição das tabelas
    └── src/
        ├── routes/         # Endpoints da API
        ├── controllers/    # Lógica de cada rota
        ├── middlewares/    # Auth JWT, validações
        ├── services/       # Regras de negócio
        └── utils/          # Prisma client e cálculos financeiros
```

---

# ⚙️ Como rodar localmente

```bash
# Clone o repositório
git clone https://github.com/SEU_USUARIO/casa-ruptura.git

# Entre na pasta
cd casa-ruptura

# Instale as dependências
npm install

# Configure as variáveis de ambiente
cp server/.env.example server/.env

# Rode as migrations do banco
cd server
npx prisma migrate dev
cd ..

# Inicie frontend + backend
npm run dev
```

---

# 🔑 Variáveis de ambiente

| Variável | Descrição | Exemplo |
|---|---|---|
| `DATABASE_URL` | String de conexão PostgreSQL | `postgresql://user:pass@host:5432/db` |
| `JWT_SECRET` | Segredo para assinatura JWT | string longa e aleatória |
| `JWT_EXPIRES_IN` | Tempo de expiração do token | `8h` |
| `PORT` | Porta do servidor | `3333` |

---

# 🚀 Deploy

Hospedado no Railway com:

- frontend estático
- backend Node.js
- PostgreSQL

Tudo dentro de um único projeto.

---

# 📊 Status do projeto

🚧 Em desenvolvimento

---

# 📄 Licença

Este projeto foi desenvolvido para fins de portfólio e estudo.

---

Feito com 💻 e ☕ por [@giordanamartins](https://github.com/giordanamartins)
