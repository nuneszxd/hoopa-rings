<img align="right" alt="Hoopa" width="200" src="https://media1.tenor.com/m/z0tmdHcp77MAAAAd/hoppa.gif">

# 💍 hoopa-rings

> O Hoopa abre anéis para outros lugares. Aqui, cada anel é um serviço que fica sob vigia.

**Um monitor de serviços** simples e auto-hospedado: ele testa suas URLs de tempo em tempo, guarda o histórico e mostra se o serviço está no ar, lento ou fora.

## 🎯 O problema

Você sobe um site, uma API ou um servidor em casa. Se ele cair de madrugada, você só descobre quando alguém reclama. O `hoopa-rings` responde três perguntas:

- Meu serviço está no ar **agora**?
- Como ele se comportou nas últimas 24 horas (uptime e latência)?
- Quando ele cair, como eu fico sabendo **na hora**?

Este é também um projeto de **aprendizado em público**: feito aos poucos, com issues pequenas e commits frequentes, para treinar a stack e as boas práticas.

## 🔮 Os 4 anéis

| Anel | Tema | Stack | Status |
|---|---|---|---|
| 💍 1 | Fundação: ambiente e banco | Bash, SQLite | 🟡 em andamento |
| 💍 2 | Checker: vigiar os serviços | Python, SQLite | ⚪ a fazer |
| 💍 3 | API: consultar status e histórico | Node.js | ⚪ a fazer |
| 💍 4 | Entrega: containers, CLI, CI e alertas | Docker, Bash, GitHub Actions | ⚪ a fazer |

Cada anel é um **milestone** com issues pequenas. Acompanhe em [Issues](../../issues) e [Milestones](../../milestones).

## 🗺️ Como funciona

```
 serviços na internet
        ▲
        │ HTTP a cada N segundos
   checker/ (Python) ──grava──> SQLite <──lê── api/ (Node.js) <── cli/ (Bash) e painéis
```

Detalhes e decisões em [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## 🧰 Stack

Python · Node.js · SQLite · Bash · Docker · GitHub Actions

## 🤝 Como o projeto é tocado

Uma issue por vez, uma branch por issue, um PR por issue. Veja o [CONTRIBUTING.md](CONTRIBUTING.md).

## 📄 Licença

MIT.
