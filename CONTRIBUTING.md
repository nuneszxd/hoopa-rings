# Como trabalhar neste repo

Fluxo de toda issue:

1. Leia a issue inteira (contexto, objetivo, critérios de aceite).
2. Crie uma branch a partir da `main`: `tipo/numero-descricao-curta`, por exemplo `feat/3-init-db`.
3. Faça commits pequenos, com mensagem no padrão abaixo.
4. Abra um PR que **fecha a issue** (`Closes #3` na descrição) e preencha o template.
5. Revise o próprio PR antes de pedir revisão. Depois do merge (squash), apague a branch.

## Mensagens de commit

`tipo(área): o que mudou`, no imperativo e em até 72 caracteres.

Tipos: `feat`, `fix`, `docs`, `chore`, `test`, `refactor`.
Áreas: `bash`, `python`, `node`, `sqlite`, `docker`, `ci`, `docs`.

Exemplo: `feat(python): salva pokemon no sqlite com upsert`

## Definição de pronto

- Todos os critérios de aceite da issue estão marcados.
- Dá para rodar do zero seguindo o que está no README da pasta.
- Sem segredos, sem arquivos gerados no commit.
- O PR tem descrição curta do que foi feito e do que foi aprendido.
