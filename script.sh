#!/usr/bin/env bash
set -euo pipefail

DATE=$(date +%Y-%m-%d)
BASE_DIR="$HOME/Desktop/bash-pipeline"
RAW_DIR="$BASE_DIR/data/raw"
PROCESSED_DIR="$BASE_DIR/data/processed"
LOG_FILE="$BASE_DIR/logs/pipeline_$DATE.log"
URL="https://raw.githubusercontent.com/datasets/population/master/data/population.csv"

log() {
  local level="$1"
  local msg="$2"
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $msg" | tee -a "$LOG_FILE"
}

baixar() {
  log "INFO" "Iniciando download"
  
  mkdir -p "$RAW_DIR"
  
  if curl -fsSL --retry 3 --retry-delay 5 \
       -o "$RAW_DIR/population_$DATE.csv" "$URL"; then
    log "INFO" "Download concluído: population_$DATE.csv"
  else
    log "ERROR" "Falha no download"
    exit 1
  fi
}

processar() {
  local input="$RAW_DIR/population_$DATE.csv"
  local output="$PROCESSED_DIR/population_brasil_$DATE.csv"

  log "INFO" "Iniciando processamento"

  mkdir -p "$PROCESSED_DIR"

  head -1 "$input" > "$output"

  grep "BRA" "$input" | awk -F',' '$3 >= 2000' >> "$output"

  local total=$(wc -l < "$output")
  log "INFO" "Processamento concluído. Linhas: $total"
}

main() {
  log "INFO" "=== Iniciando pipeline ==="
  baixar
  processar
  log "INFO" "=== Pipeline finalizado ==="
}

main