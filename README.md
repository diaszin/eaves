# Eaves

Eaves é um projeto acadêmico voltado ao bem-estar e à saúde mental de estudantes universitários. O ecossistema é composto por aplicativo móvel, plataforma de gestão backoffice e API REST.

## Componentes

- `app/`: aplicativo mobile e web feito com React Native, Expo e TypeScript. A navegação usa Expo Router.
- `platform/`: plataforma backoffice web feita com React, TypeScript, Vite e Tailwind CSS, seguindo o padrão Three-Pane Application Layout, voltada para coordenadores, professores, recepcionistas, estagiários e supervisores.
- `server/`: API REST em NestJS, com autenticação, controle de acesso e persistência em PostgreSQL.
- `docker-compose.yml`: ambiente local com API, plataforma backoffice (`platform`) e banco de dados.
- `docker-compose.prod.yml`: configuração de containers para execução em produção.
- `specs/`: especificações, planos e tarefas das funcionalidades (Spec-Driven Development).
- `.github/workflows/`: pipelines de deploy (app web no Azure Static Web Apps e API em VM Azure).

## Funcionalidades

- Cadastro e login por e-mail/senha ou conta Microsoft (OAuth com PKCE), com redefinição de senha e bloqueio de e-mails.
- Agendamento de consultas, com cancelamento, consulta por paciente e envio de convite `.ics` por e-mail ao paciente e ao profissional.
- Questionários (PHQ-9) com consulta por paciente e exportação (Excel e PDF) na plataforma.
- Diário pessoal do paciente, visível a profissionais autorizados.
- Gestão de usuários, funcionários e agendas na plataforma backoffice.
- App com transições de tela na web, animações e microinterações nos botões.

## Requisitos

- Node.js compatível com Expo e NestJS.
- npm para o aplicativo e plataforma; Yarn 1.22.22 para o servidor e o build de produção.
- Docker Desktop e Docker Compose para subir a API, a plataforma e o banco juntos.

## Início rápido com Docker

1. Crie `server/.env` com as configurações do PostgreSQL, da API e do JWT. Exemplo para desenvolvimento:
   
   ```env
   POSTGRES_USER=eaves
   POSTGRES_PASSWORD=change-me
   POSTGRES_DB=eaves
   POSTGRES_HOST=eaves-db
   POSTGRES_PORT=5432
   DATABASE_URL=postgresql://eaves:change-me@eaves-db:5432/eaves
   JWT_SECRET=replace-with-a-long-random-secret
   ALLOWED_ORIGINS=http://localhost:8081,http://localhost:5173
   PORT=3000
   PASSWORD_RESET_URL=https://app.eaves.com/reset-password
   MICROSOFT_CLIENT_ID=seu-client-id-do-entra
   MICROSOFT_CLIENT_SECRET=seu-client-secret-do-entra
   AZURE_EMAIL_SENDER=remetente@seu-dominio.com
   AZURE_COMMUNICATION_SERVICES_CONNECTION_STRING=sua-connection-string
   ```

   `MICROSOFT_CLIENT_ID` e `MICROSOFT_CLIENT_SECRET` habilitam o login Microsoft; `AZURE_EMAIL_SENDER` e `AZURE_COMMUNICATION_SERVICES_CONNECTION_STRING` habilitam o envio de e-mails (redefinição de senha e convites de agendamento).
   
   Use valores próprios para senhas e segredos. O arquivo `.env` não deve ser versionado.

2. Na raiz do repositório, inicie os serviços (API, Banco e Plataforma Backoffice):
   
   ```bash
   docker compose up --build
   ```

   - A plataforma backoffice estará disponível em: [http://localhost:5173/hub/](http://localhost:5173/hub/) (o caminho base é `/hub/`, configurável via `VITE_BASE_URL`)
   - A API usa o prefixo global `/api`; a documentação interativa (Swagger, apenas fora de produção) fica em: [http://localhost:3000/api](http://localhost:3000/api)

   O Compose de desenvolvimento monitora alterações em `server/src` e reinicia a API automaticamente. Alterações em `platform/src` são atualizadas pelo HMR do Vite; o polling está habilitado para funcionar com os volumes do Docker, inclusive no Windows.

3. Em outro terminal, configure e inicie o aplicativo móvel (se necessário):
   
   ```bash
   cd app
   npm install
   ```
   
   Crie `app/.env` e configure a URL da API:
   
   ```env
   EXPO_PUBLIC_API_URL=http://localhost:3000
   ```
   
   Para testar em um celular físico, substitua `localhost` pelo IP local do computador, por exemplo `http://192.168.1.20:3000`.
   
   ```bash
   npx expo start
   ```

## Arquitetura e padrões de projeto

O repositório segue uma arquitetura cliente-servidor distribuída:

```mermaid
flowchart LR
  subgraph Frontend
    A[App Expo / React Native]
    P[Platform / React Three-Pane]
  end

  subgraph Backend
    API[NestJS API REST]
    DB[(PostgreSQL)]
  end

  A -->|HTTP / Bearer JWT| API
  P -->|HTTP / Bearer JWT| API
  API --> DB
```

### Plataforma Backoffice (`platform/`)

- **Three-Pane Application Layout**:
  - **Pane 1 (Navigation Rail - 64px)**: Barra vertical compacta com ícones, atalhos, controle de perfil, logout e controle de permissões por perfil (role-based).
  - **Pane 2 (Section Panel - 280px)**: Lista navegável com filtro de busca e badges para itens da seção selecionada.
  - **Pane 3 (Detail / Workspace Pane - flex-1)**: Painel principal para detalhamento, visualização profunda e formulários de criação/edição.
- **Controle de Acesso por Perfil (RBAC)**:
  - `coordinator`: Acesso completo (Dashboard, Agendamentos, Gestão de Usuários, Avaliações PHQ-9 e Diários).
  - `professor`: Avaliações PHQ-9, Diários dos pacientes e Agendamentos.
  - `lobby` (Recepcionista): Gestão e criação de agendamentos e listagem de usuários.
  - `trainee` (Estagiário): Visualização de seus agendamentos e notas; o papel do usuário é incluído no token de autenticação.
  - `patient`: Acesso bloqueado na plataforma backoffice, redirecionando para o aplicativo móvel.

## Mais documentação

- [`server/README.md`](server/README.md): configuração, rotas, migrações e testes da API (inclui o script `yarn seed:demo` para dados de demonstração).
- [`app/README.md`](app/README.md): configuração do aplicativo móvel.

### Licença

Consulte os arquivos de licença de cada componente do projeto antes de redistribuí-lo.
