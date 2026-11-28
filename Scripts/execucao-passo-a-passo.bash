#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
: "${NEO4J_DEMO_PASSWORD:?Defina NEO4J_DEMO_PASSWORD para a instância local}"

python Scripts/preparacao-dataset.py
docker run -d \
  --name neo4j-instagram \
  -p 127.0.0.1:7474:7474 -p 127.0.0.1:7687:7687 \
  -e "NEO4J_AUTH=neo4j/${NEO4J_DEMO_PASSWORD}" \
  -v "$PWD/instagram_clean.csv:/var/lib/neo4j/import/instagram_clean.csv:ro" \
  neo4j:5.26.0

printf '%s\n' 'Quando a instância estiver pronta, abra http://localhost:7474 e execute Scripts/carga-neo4j.cypher conforme o README.'
