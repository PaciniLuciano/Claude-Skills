# Migração de um projeto para o padrão multi-IA

Roteiro para QUALQUER IA (Claude Code, Codex, Gemini) migrar um repositório para o padrão.
Siga as etapas na ordem. Pare nos pontos marcados com ⏸ e espere a aprovação do Pacini.

Regras gerais desta migração:
- Não altere lógica do app. A migração mexe só em organização, documentação e ambiente.
- Não apague nada sem aprovação (inclusive pastas `venv`).
- Nada do que existe hoje nas instruções do projeto pode se perder: tudo é movido, nunca descartado.
- Fale em português simples. O Pacini não é programador.

---

## Etapa 0 — Situação do repositório ⏸

1. Rode `git status -sb` e `git fetch` e mostre: branch atual, se está `ahead`/`behind`, arquivos não salvos.
2. Se houver mudança não salva ou commit não enviado, pare e pergunte o que fazer.
3. Se a branch atual não for a `main`/`master`, pergunte: "Esse trabalho já pode entrar na main antes da migração?"
4. Crie a branch `migracao/padrao` a partir da branch combinada.

## Etapa 1 — Inventário ⏸

Leia e liste o que existe: `CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, `REVIEWER.md`, `README.md`, `docs/`,
`.claude/` (agents, skills), `requirements.txt`, `pyproject.toml`, `.bat`, pastas `venv`/`.venv`.

Mostre um resumo curto: o que o projeto faz, como roda hoje, quais regras já existem.
Pergunte o que estiver em dúvida (ex.: comando para rodar o app, onde ficam os dados).

## Etapa 2 — Ambiente Python com uv

1. Crie `.python-version` com `3.12`.
2. Se não houver `pyproject.toml`: `uv init --bare`. Depois, se houver `requirements.txt`: `uv add -r requirements.txt`.
3. Rode `uv sync` e confirme que o ambiente `.venv` foi criado.
4. Mantenha um `requirements.txt` gerado para compatibilidade: `uv export --no-hashes -o requirements.txt`.
5. Garanta no `.gitignore`: `.venv/`, `venv/`, `__pycache__/`, `.claude/settings.local.json`.
6. ⏸ Liste as pastas de ambiente antigas (`venv`, `env`) e pergunte se pode apagá-las.

## Etapa 3 — Instruções únicas (AGENTS.md)

1. Monte o `AGENTS.md` a partir de `padrao/modelos/AGENTS.md`, preenchendo com o que existe no projeto.
2. Todo o conteúdo dos `CLAUDE.md`/`GEMINI.md`/`AGENTS.md` antigos vai para o novo `AGENTS.md`.
3. O `CLAUDE.md` passa a ter só o conteúdo de `padrao/modelos/CLAUDE.md` (que importa o AGENTS.md)
   mais o que for exclusivo do Claude (subagentes, skills).
4. Copie `padrao/modelos/.gemini/settings.json` para o projeto.
5. ⏸ Mostre uma tabela "regra antiga → onde ficou no novo AGENTS.md", provando que nada se perdeu.

## Etapa 4 — Memória do projeto (docs/) ⏸

Crie a partir de `padrao/modelos/docs/`, preenchendo com o que já se sabe:
- `PROJECT_STATE.md` — onde estamos e próximos passos
- `DECISIONS_LOG.md` — decisões já tomadas que aparecem no histórico ou nas instruções antigas
- `LEARNINGS.md` — erros e cuidados já registrados
- `METRICS.md` — métricas do projeto (pode começar vazio, com a estrutura)
- `ANTI_GOALS.md` — o que o projeto NÃO vai fazer

Se o projeto já tiver documentos equivalentes, aproveite-os em vez de duplicar.
Peça ao Pacini para confirmar os próximos passos e os anti-objetivos: são decisões dele.

## Etapa 5 — Rodar com uv

1. Ajuste os `.bat` e os comandos do README para `uv run` (ex.: `uv run streamlit run app.py`).
2. Se não existir, crie `verificar.bat` a partir de `padrao/modelos/verificar.bat`. Se o projeto ainda não tem testes, troque a linha do pytest por um teste rápido que exista (ex.: importar o app) e registre em PROJECT_STATE que faltam testes.

## Etapa 6 — Verificação com provas

1. Rode o app ou os testes com `uv run` e mostre a saída real.
2. Rode `git diff --stat` e confirme que nenhum arquivo de código do app foi alterado.
3. Releia o AGENTS.md novo e confira contra a tabela da Etapa 3.

## Etapa 7 — Fechamento ⏸

1. Entregue o fechamento padrão: arquivos alterados, comandos rodados e resultado,
   o que não foi testado, pendências, comando para rodar no notebook corporativo
   (`uv sync` e depois `uv run ...`).
2. Faça o commit na branch `migracao/padrao`, envie e abra um PR.
3. Só faça merge na main com o OK do Pacini.
