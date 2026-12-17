# Arquitetura

Fluxo de dados:

```
PokeAPI -> ingest (Python) -> SQLite -> api (Node.js) -> cli (Bash)
```

## Contratos entre as partes

Esses contratos existem para as partes poderem ser feitas em ordem e testadas sozinhas.

### Banco (db/)
- Arquivo SQLite em `data/rings.db` (ignorado pelo git).
- Tabelas planejadas: `pokemon`, `types`, `pokemon_types`. O desenho exato é a primeira decisão do Anel 1.

### Ingestão (ingest/)
- Entrada: um intervalo de ids ou um limite (`--limit`).
- Saída: linhas no banco. Rodar duas vezes não pode duplicar nada (idempotente).

### API (api/)
- Lê o banco, não escreve.
- Rotas planejadas: `GET /health`, `GET /pokemon/:id`, `GET /pokemon?type=&limit=`.
- Respostas em JSON, com status HTTP corretos.

### CLI (cli/)
- Script Bash que chama a API e mostra o resultado legível no terminal.

## Decisões em aberto
Cada decisão importante vira um registro curto aqui, com data e motivo.
