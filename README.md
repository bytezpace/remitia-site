# remitia-site

Site institucional do **Remitia** — app Android gratuito de recibos e orçamentos em PDF.

Site estático: HTML + CSS puros, sem build, sem dependências, sem JavaScript.

## Rodar localmente

```bash
make start          # http://localhost:8080
make start PORT=3000
make open           # sobe e abre no navegador
make check          # valida arquivos, JSON-LD e links internos
make help
```

Requer apenas `python3` e `make`.

## Estrutura

```
index.html          landing page
suporte.html        central de ajuda (URL de suporte da Play Store)
privacidade.html    política de privacidade (exigida pela Play Store)
termos.html         termos de uso
robots.txt          libera crawlers, inclusive de buscadores de IA
sitemap.xml         mapa do site
llms.txt            resumo estruturado para LLMs e buscadores de IA
site.webmanifest    ícones e metadados PWA
assets/css/         folha de estilo única
assets/img/         ícones, imagem OG e capturas de tela em WebP
```

## SEO

- Meta tags completas: `title`, `description`, `canonical`, Open Graph e Twitter Card
- JSON-LD: `MobileApplication`, `Organization`, `WebSite`, `HowTo` e `FAQPage`
- `sitemap.xml`, `robots.txt` e `llms.txt`
- HTML semântico, um único `<h1>` por página, `alt` em todas as imagens
- Sem fontes ou scripts externos; imagens em WebP com `width`/`height` e `loading="lazy"`

## Publicação

Qualquer host de arquivos estáticos serve (GitHub Pages, Cloudflare Pages, Netlify, Vercel).
Basta apontar o domínio `remitia.com.br` para a raiz do repositório.

## Antes de publicar

- Confirmar o e-mail `suporte@remitia.com.br` (usado em suporte, privacidade e termos)
- Cadastrar o site no Google Search Console e enviar o `sitemap.xml`
