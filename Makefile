# Remitia — site estático. Sem build, sem dependências.

PORT ?= 8080

.PHONY: start serve open check clean help

## start: sobe o site localmente em http://localhost:$(PORT)
start:
	@echo "Remitia rodando em http://localhost:$(PORT)  (Ctrl+C para parar)"
	@python3 -m http.server $(PORT) --bind 127.0.0.1

## serve: alias de start
serve: start

## open: sobe o site e abre no navegador padrão
open:
	@( sleep 1 && xdg-open "http://localhost:$(PORT)" >/dev/null 2>&1 & ) ; $(MAKE) start

## check: valida links internos, arquivos obrigatórios e o JSON-LD
check:
	@echo "==> Arquivos obrigatórios"
	@for f in index.html suporte.html privacidade.html termos.html \
	          robots.txt sitemap.xml site.webmanifest llms.txt favicon.ico; do \
	  [ -f "$$f" ] && echo "  ok   $$f" || { echo "  FALTA $$f"; exit 1; }; \
	done
	@echo "==> JSON-LD e manifest"
	@python3 -c "import json,re,sys,pathlib; \
	blocks=[b for p in pathlib.Path('.').glob('*.html') \
	  for b in re.findall(r'<script type=\"application/ld\+json\">(.*?)</script>', p.read_text(), re.S)]; \
	[json.loads(b) for b in blocks]; \
	json.loads(pathlib.Path('site.webmanifest').read_text()); \
	print('  ok   %d bloco(s) JSON-LD + manifest' % len(blocks))"
	@echo "==> Referências locais"
	@python3 -c "import re,pathlib,sys; \
	bad=[(str(p),u) for p in pathlib.Path('.').glob('*.html') \
	  for u in re.findall(r'(?:href|src)=\"(/[^\"#?]*)\"', p.read_text()) \
	  if not pathlib.Path('.'+u).exists() and u!='/']; \
	[print('  QUEBRADO %s -> %s' % b) for b in bad]; \
	sys.exit(1) if bad else print('  ok   todas as referências locais existem')"
	@echo "Tudo certo."

## clean: remove arquivos temporários
clean:
	@find . -name '*.pyc' -o -name '__pycache__' -o -name '.DS_Store' | xargs rm -rf 2>/dev/null || true
	@echo "limpo"

## help: lista os targets
help:
	@grep -E '^## ' $(MAKEFILE_LIST) | sed 's/## /  make /'
