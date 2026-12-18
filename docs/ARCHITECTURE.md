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
- Duas tabelas principais: `servicos` (o que vigiamos) e `checagens` (cada tentativa de acessar um serviço). O schema fica em `db/schema.sql`.
- Cada checagem guarda o `servico_id` de quem ela pertence. Se um serviço for apagado, as checagens dele vão junto (`ON DELETE CASCADE`).
- O SQLite não aplica chave estrangeira sozinho. Quem abrir o banco precisa rodar `PRAGMA foreign_keys = ON` em cada conexão, senão ele aceita checagem de serviço que não existe.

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

## Decisões tomadas
Cada decisão importante vira um registro curto aqui, com data e motivo.

### Data e hora das checagens (2026-12-18)
Guardamos como número inteiro, em segundos Unix (`verificado_em INTEGER`), sempre em UTC.

Por que:
- O SQLite não tem tipo de data de verdade. As opções são texto (ISO 8601) ou número.
- Com número, "checagens das últimas 24h" vira uma conta simples: `agora - 86400`. Comparar e ordenar também é direto.
- Ocupa pouco espaço e não tem problema de formato nem de fuso horário.
- O custo é que ninguém lê o número de cabeça. Para ver a data, usa `datetime(verificado_em, 'unixepoch')` no SQLite.

## Decisões em aberto
Ainda precisamos decidir:
- Regra para `up`, `slow` e `down` (incluindo 3xx e 4xx).
- Se `slow` conta como "no ar" no cálculo de uptime.
- Formato de paginação das listas.
