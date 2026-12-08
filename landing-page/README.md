# Landing page do Eaves

Página estática e responsiva do Eaves. Não exige instalação de dependências.

Para visualizar localmente, abra um terminal nesta pasta e execute:

```bash
python -m http.server 4173
```

Depois, acesse `http://localhost:4173`.

Os botões de cadastro, login e termos apontam para as rotas do app (`/sign-up`,
`/sign-in` e `/legal_terms`). Se o app for publicado em um caminho diferente,
defina `data-app-base` no elemento `<html>` de `index.html`, por exemplo:

```html
<html lang="pt-BR" data-app-base="/app">
```

As fontes Manrope e DM Sans são carregadas do Google Fonts; sem conexão, a
página usa fontes de sistema como alternativa.
