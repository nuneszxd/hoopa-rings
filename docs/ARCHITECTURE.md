# Arquitetura

Fluxo de dados:

```
serviços na internet <──HTTP── checker (Python) ──grava──> SQLite <──lê── api (Node.js) <── cli (Bash)
```

## Vocabulário

- **Anel (serviço):** uma URL vigiada.
- **Checagem:** uma tentativa de acessar o anel e o que aconteceu.
- **Estado:** `up`, `slow` ou `down`, calculado a partir de uma checagem.

## Contratos entre as partes

Existem para as partes poderem ser feitas em ordem e testadas sozinhas.

### Banco (db/)
- Arquivo SQLite em `data/rings.db` (ignorado pelo git).
- Duas tabelas principais: serviços vigiados e checagens. O desenho exato é a primeira decisão do Anel 1.

### Checker (checker/)
- Lê do banco os serviços ativos, acessa cada URL e grava uma checagem por rodada.
- Um serviço que falha não pode impedir a checagem dos outros.

### API (api/)
- Lê o banco, **não escreve**.
- Rotas planejadas: `GET /health`, `GET /services`, `GET /services/:id/status`, `GET /services/:id/history`.
- Respostas em JSON, com status HTTP corretos.

### CLI (cli/)
- Script Bash. Consulta a API para ver estado e histórico.
- Cadastro de serviço grava direto no banco, com cuidado contra injeção de SQL.

## Decisões em aberto
Cada decisão importante vira um registro curto aqui, com data e motivo. Já esperadas:
- Como guardar data e hora no SQLite.
- Regra para `up`, `slow` e `down` (incluindo 3xx e 4xx).
- Se `slow` conta como "no ar" no cálculo de uptime.
- Formato de paginação das listas.
