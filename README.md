# bash-pipeline

Mini projeto de estudos — Fase 1: Linux e Bash.

Pipeline em bash puro que baixa dados públicos, filtra e processa com `awk` e `grep`, e loga cada etapa com timestamp.

## O que o script faz

1. Baixa CSV de população mundial (World Bank via GitHub)
2. Filtra apenas Brasil (`BRA`) e anos a partir de 2000
3. Salva dado processado em `data/processed/`
4. Loga cada etapa em `logs/` com data e hora

## Estrutura
```
bash-pipeline/
├── script.sh          # pipeline principal
├── data/
│   ├── raw/           # dado bruto baixado
│   └── processed/     # dado filtrado
└── logs/              # logs de execução por data
```

## Como rodar

```bash
mkdir -p logs && bash script.sh
```

## Conceitos praticados

- Shebang e `set -euo pipefail`
- Funções, variáveis e escopo local
- `curl` com retry e flags de segurança
- `grep` e `awk` para filtragem de CSV
- `tee` para log simultâneo em terminal e arquivo
- Agendamento com `cron`

## Stack

`bash` `curl` `awk` `grep` `cron`

## Contexto

Parte do roadmap pessoal de Data Engineering.  
Bash para orquestração simples — Python e Airflow para pipelines robustos.
