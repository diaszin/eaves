# API Eaves

API REST do projeto Eaves, construída com NestJS, TypeScript e PostgreSQL. Ela oferece autenticação, autorização, agendamentos, agendas, questionários PHQ-9, diário pessoal e envio de e-mails. A documentação interativa Swagger é servida em `/api` (apenas fora de produção).

## Requisitos

- Node.js e Yarn 1.22.22 (o projeto inclui `yarn.lock`).
- PostgreSQL 17, localmente ou via Docker.

## Configuração local

Na pasta `server/`, crie um arquivo `.env`:

```env
POSTGRES_USER=eaves
POSTGRES_PASSWORD=change-me
POSTGRES_DB=eaves
POSTGRES_HOST=localhost
POSTGRES_PORT=5432
DATABASE_URL=postgresql://eaves:change-me@localhost:5432/eaves
JWT_SECRET=replace-with-a-long-random-secret
PASSWORD_RESET_URL=https://app.eaves.com/reset-password
MICROSOFT_CLIENT_ID=seu-client-id-do-entra
MICROSOFT_CLIENT_SECRET=seu-client-secret-do-entra
AZURE_EMAIL_SENDER=remetente@seu-dominio.com
AZURE_COMMUNICATION_SERVICES_CONNECTION_STRING=sua-connection-string
ALLOWED_ORIGINS=http://localhost:8081
PORT=3000
```

`DATABASE_URL` é obrigatório. Os valores de usuário, senha e banco devem corresponder ao PostgreSQL em uso. Não versione `.env` nem use os valores de exemplo em produção.
`PASSWORD_RESET_URL` deve apontar para a página que recebe o token de redefinição; se omitida, a API usa `https://app.eaves.com/reset-password`.

Instale as dependências e execute a API em modo de desenvolvimento:

```bash
yarn install
yarn start:dev
```

Por padrão, a API fica em `http://localhost:3000` e o Swagger em `http://localhost:3000/api`.

## Executar com Docker Compose

O Compose da raiz inicializa a API e o PostgreSQL. Configure `server/.env` primeiro, usando `POSTGRES_HOST=eaves-db`, e então execute na raiz do repositório:

```bash
docker compose up --build
```

Para acompanhar os logs da API:

```bash
docker compose logs -f api
```

## Rotas disponíveis

Todas as rotas têm o prefixo global `/api` (ex.: `POST /api/auth/login`).

- **Autenticação (`/auth`)**
  - `POST /auth/signup`: cria uma conta.
  - `POST /auth/login`: autentica e retorna os dados de acesso.
  - `POST /auth/microsoft`: troca um código OAuth com PKCE por uma sessão Eaves.
  - `GET` e `PATCH /auth/profile`: consulta e atualiza o perfil.
  - `PUT /auth/profile/change-password`: altera a senha.
  - `POST /auth/password/forgot` e `POST /auth/password/reset`: solicita e conclui a redefinição de senha.
- **Agendamentos (`/appointments`)**
  - `POST /appointments` e `GET /appointments`: cria e lista os agendamentos do usuário autenticado (a criação envia convite `.ics` por e-mail).
  - `GET /appointments/all`: lista todos os agendamentos.
  - `GET /appointments/professionals/:professionalId/monthly-count`: contagem mensal por profissional.
  - `GET`, `PATCH` e `DELETE /appointments/:id`: consulta, atualiza ou remove.
  - `PATCH /appointments/:id/cancel`: cancela um agendamento.
- **Agendas (`/schedules`)**: `POST`, `GET`, `GET /:id`, `PATCH /:id`, `DELETE /:id` e `GET /schedules/user/:userId/slots` (horários disponíveis).
- **Funcionários (`/employees`)**: `GET` e `GET /employees/:id`.
- **Questionário PHQ-9 (`/survey`)**
  - `GET /survey/phq`: obtém o questionário.
  - `POST /survey/phq/daily/answer`: registra a resposta diária.
  - `GET /survey/phq/daily/verify`: verifica se já foi respondido hoje.
  - `GET /survey/phq/daily/responses` e `GET /survey/phq/daily/responses/:id`: consultam respostas.
- **Diário pessoal (`/personal-journal`)**: `POST`, `GET`, `GET /journal/:id` e `GET /personal-journal/emotions`.
- **Configurações (`/settings/general`)**: `GET` e `PATCH`.

Consulte o Swagger para os esquemas de entrada e resposta. As rotas protegidas exigem autenticação; as políticas de autorização por perfil (coordinator, professor, lobby, trainee, patient) são aplicadas conforme a operação.

## Dados de demonstração

Com a API em execução, popule uma instância com dados fictícios:

```bash
yarn seed:demo
yarn seed:demo --patients 40 --days 60
yarn seed:demo --no-db   # apenas via endpoints, sem coordinator/lobby/trainee
```

O script usa os endpoints reais da API e acessa o banco apenas para promover usuários a coordinator/lobby/trainee e retroagir datas. É idempotente. Variáveis aceitas: `API_URL`, `SEED_PASSWORD` e `DATABASE_URL`.

## Testes e qualidade

```bash
yarn test
yarn test:e2e
yarn test:cov
yarn lint
yarn build
```

`test` executa a suíte unitária, `test:e2e` executa os testes end-to-end e `test:cov` gera cobertura.

## Migrações

Os scripts de migração usam `DATABASE_URL` e `src/data-source.ts`:

```bash
yarn migration:show
yarn migration:run
yarn migration:revert
```

Para gerar uma migração a partir de alterações no modelo, informe o caminho e o data source:

```bash
yarn migration:generate src/migration/NomeDaMigracao -d src/data-source.ts
```

Em desenvolvimento, o TypeORM também sincroniza o schema automaticamente; em produção essa sincronização fica desativada, então valide e execute migrações explicitamente.

## Aplicativo

Para iniciar o app mobile e configurar a URL da API, consulte o [README do aplicativo](../app/README.md) ou o [README principal](../README.md).
