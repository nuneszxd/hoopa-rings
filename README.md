<img align="right" alt="Hoopa" width="200" src="https://media1.tenor.com/m/z0tmdHcp77MAAAAd/hoppa.gif">

# 💍 hoopa-rings

> O Hoopa abre anéis e puxa coisas de lugares distantes. Este projeto faz o mesmo com dados de Pokémon.

Um projeto de **aprendizado em público**: puxar dados da [PokeAPI](https://pokeapi.co/), guardar em **SQLite**, servir por uma API em **Node.js**, empacotar em **Docker** e operar tudo com scripts **Bash** e **Python**.

Não é um produto. É um treino de sintaxe e de boas práticas, feito aos poucos e com commits frequentes.

## 🔮 Os 4 anéis

| Anel | Tema | Stack | Status |
|---|---|---|---|
| 💍 1 | Fundação: ambiente e banco | Bash, SQLite | 🟡 em andamento |
| 💍 2 | Ingestão: puxar e salvar os dados | Python, SQLite | ⚪ a fazer |
| 💍 3 | API: servir os dados | Node.js | ⚪ a fazer |
| 💍 4 | Entrega: containers, CLI e CI | Docker, Bash, GitHub Actions | ⚪ a fazer |

Cada anel é um **milestone** com issues pequenas. Acompanhe em [Issues](../../issues) e [Milestones](../../milestones).

## 🗺️ Como funciona (visão geral)

```
PokeAPI ──(ingest/ Python)──> SQLite ──(api/ Node.js)──> HTTP ──(cli/ Bash)──> você
                                 ▲
                      (db/ schema + scripts/)
```

Detalhes e contratos em [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## 🧰 Stack

Node.js · Python · Bash · SQLite · Docker · GitHub Actions

## 🤝 Como o projeto é tocado

Trabalho por issues, uma branch por issue e um PR por issue. Veja o [CONTRIBUTING.md](CONTRIBUTING.md).

## 📄 Licença

MIT. Os dados de Pokémon pertencem aos respectivos donos e vêm da PokeAPI.
