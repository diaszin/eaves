# Aplicativo Eaves

Aplicativo mobile (Android e iOS) e web (PWA) do Eaves, escrito em **Flutter**. O código segue **arquitetura limpa por feature**. Toda a interface é montada com o design system `eaves_design_system`, e regras de lint próprias impedem que o padrão seja quebrado.

## Requisitos

- [FVM](https://fvm.app). A versão do Flutter fica fixada em `.fvmrc` (3.50.0). Rode sempre `fvm flutter …` / `fvm dart …`, nunca o `flutter` global.
- A API (`server/`) rodando localmente: `docker compose up` na raiz.
- Para Android, Android Studio com um emulador. Para iOS, Xcode (somente macOS).

## Configuração

```bash
cd app
fvm install                  # baixa o Flutter de .fvmrc
fvm flutter pub get
cp env/example.json env/dev.json
```

O app lê a configuração de `--dart-define` (veja `lib/core/env/env.dart`):

| Chave | Uso |
|---|---|
| `API_URL` | URL da API. No emulador Android use `http://10.0.2.2:3000`; no celular físico, o IP do computador. |
| `MICROSOFT_CLIENT_ID` | Client id do app no Microsoft Entra ID. |
| `MICROSOFT_REDIRECT_URL` | Redirect do login Microsoft **no web**: `<origem>/auth.html`. |

No Entra ID, registre dois redirect URIs:
- `eaves://auth`, como "Mobile and desktop" (Android e iOS);
- `https://<domínio>/auth.html`, como SPA (web).

O app envia à API o mesmo `redirectUri` usado no fluxo.

## Executar

```bash
fvm flutter run --dart-define-from-file=env/dev.json                                # Android/iOS
fvm flutter run -d chrome --web-port 8081 --dart-define-from-file=env/dev.json      # Web (porta liberada no CORS da API)
```

## Comandos do dia a dia

```bash
fvm dart run build_runner build -d          # gera *.g.dart / *.freezed.dart (versionados)
fvm flutter analyze                         # inclui as regras do eaves_lints
fvm dart format lib test                    # largura 120 (analysis_options.yaml)
fvm flutter test                            # unit, widget, arquitetura e smoke
cd packages/eaves_design_system && fvm flutter test               # componentes + goldens
cd packages/eaves_design_system && fvm flutter test --update-goldens  # só ao mudar visual de propósito
fvm flutter build web --release --dart-define-from-file=env/prod.json
```

> No Windows, se o `build_runner` falhar ao compilar em AOT (caminho com acento), use `fvm dart run build_runner build -d --force-jit`.

## Arquitetura

```
lib/
  main.dart, app.dart          # bootstrap (ProviderScope, pt-BR, retrato) e MaterialApp.router
  core/                        # infraestrutura sem regra de negócio
    env/  error/ (Failure, Result)  network/ (Dio, Bearer, 401/403 → logout)  storage/
    router/ (go_router, redirect puro e testado)  di/  presentation/  utils/
  features/<feature>/
    domain/        # Dart puro: entities, value_objects, repositories (contratos), use_cases
    data/          # models (json), data_sources (Dio/armazenamento), repositories (*_impl)
    presentation/  # providers (DI + controllers Riverpod), screens, widgets
packages/
  eaves_design_system/   # tokens, tema e componentes Eaves* (único lugar com cor/estilo)
  eaves_lints/           # plugin do analyzer que transforma as regras abaixo em erro
```

```mermaid
flowchart LR
  subgraph feature
    P[presentation] --> D[domain]
    DA[data] --> D
    P -. só em providers/ .-> DA
  end
  P --> DS[eaves_design_system]
  O[outra feature] -->|domain ou presentation/providers| D
```

**Regra de dependência** (verificada pelo lint `layer_boundaries` e por `test/architecture_test.dart`):
- `domain/` é Dart puro. Não importa Flutter, Dio, Riverpod, go_router nem o DS.
- `data/` não importa `presentation/`.
- Telas e widgets não importam `data/`. A composição de dependências fica em `presentation/providers/`.
- De outra feature só se usa o `domain/` ou os `presentation/providers/` (a API pública de estado). Nunca telas, widgets ou `data/`.

**Estado:** Riverpod 3, sem geração de código.
- `FutureProvider` para leituras, com nomes equivalentes às query keys do app antigo.
- `AsyncNotifier` para ações.
- As telas reagem com `listenAction`: erro abre `EavesErrorSheet` e sucesso chama `onSuccess`.
- Casos de uso retornam `Result<T>` (`Ok`/`Err(Failure)`). Exceções não atravessam camadas.

**Rotas:** os mesmos paths do app Expo, para que os links de e-mail continuem válidos (`/reset-password?token=…`). Detalhes:
- `/appointments` só aparece para quem pode agendar (estagiário não vê).
- A sessão fica em armazenamento seguro, sob a chave `auth.session`, e é revalidada a cada 60 s e ao voltar ao app.

## Design system e regras que o "engessam"

Use sempre os componentes `Eaves*` (`EavesScaffold`, `EavesText`, `EavesButton`, `EavesTextField`, `EavesCard`, `EavesChip`, `EavesGap`…) e os tokens (`EavesColors`, `EavesSpacing`, `EavesRadius`, `EavesMotion`, `EavesTextVariant`).

Fora de `packages/eaves_design_system`, o `fvm flutter analyze` acusa **erro** em:

| Regra | Proíbe | Use |
|---|---|---|
| `avoid_raw_colors` | `Color(...)`, `Colors.*` | `EavesColors` / tons (`EavesTextTone`, `EavesChipTone`…) |
| `avoid_raw_text_style` | `TextStyle(...)`, `GoogleFonts` | `EavesText` + `EavesTextVariant` |
| `avoid_material_primitives` | `Text`, `Icon`, `Scaffold`, botões, `TextField`, `Card`, `Chip`, `showModalBottomSheet`… | `EavesText`, `EavesIcon`, `EavesScaffold`, `EavesButton`, `EavesBottomSheet`… |
| `avoid_magic_spacing` | número literal em `EdgeInsets`/`SizedBox` | `EavesSpacing.*`, `EavesGap.*` |
| `layer_boundaries` | imports que quebram a regra de dependência | veja acima |

Precisa de algo que o DS não tem? Crie o componente em `packages/eaves_design_system`, com variantes fechadas (enums, sem parâmetros livres de cor ou estilo), documentação e golden test.

Dica sobre `EavesScaffold`: ele já rola o conteúdo (`scrollable: true`). Se o `body` já for rolável (`ListView`, visualizador de PDF, shell de abas), passe `scrollable: false`.

## Testes

- `test/architecture_test.dart`: camadas e nomes de arquivo (`*_use_case.dart`, `*_screen.dart`, `*_repository_impl.dart`, `*_model.dart`).
- `test/app_smoke_test.dart`: sobe o app inteiro com uma API falsa e abre todas as rotas.
- Unitários de casos de uso, repositórios (mapeamento de JSON e de erro → `Failure`), sessão/JWT, interceptor, PKCE e redirect do roteador.
- Goldens do DS, gerados no Windows. No CI (Linux) eles rodam com `--exclude-tags golden`, porque a renderização de fontes muda entre sistemas.

## Deploy

O workflow `.github/workflows/app-deploy.yml` gera o build web (`build/web`) e publica no Azure Static Web Apps. O `web/staticwebapp.config.json` garante o fallback de rotas da SPA. As variáveis do repositório mantêm os nomes `EXPO_PUBLIC_*` e são repassadas como `--dart-define`. O `app-ci.yml` roda analyze, format e testes em todo PR que toca `app/`.
