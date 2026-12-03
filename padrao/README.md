# Padrão multi-IA dos projetos

Objetivo: qualquer IA (Claude Code, Codex, Gemini) consegue abrir qualquer projeto, saber onde
estamos e continuar, sem cada uma ir para um lado.

## Como funciona
- **Instruções globais** (`globais/`): cada IA lê ao abrir qualquer projeto. Se o projeto não estiver
  no padrão, a própria IA avisa e propõe a migração. Você não precisa lembrar de nada.
- **Roteiro de migração** (`MIGRACAO.md`): o passo a passo que a IA segue, com pausas para sua aprovação.
- **Modelos** (`modelos/`): AGENTS.md, CLAUDE.md, docs/, verificar.bat e configuração do Gemini.

## Instalar no PC (uma vez)
```powershell
cd C:\Dev\Claude-Skills
git pull
.\padrao\globais\instalar-globais.ps1
```
Se o PowerShell bloquear o script, rode antes:
`Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`

## Migrar um projeto
Abra a IA dentro da pasta do projeto (ex.: `cd C:\Dev\capex_sites` e depois `claude`).
Ela vai perceber que falta o padrão e propor a migração. Se não propuser, diga:
"Migre este projeto seguindo C:\Dev\Claude-Skills\padrao\MIGRACAO.md".

## Estrutura de cada projeto depois da migração
```
projeto/
  AGENTS.md            instruções únicas para todas as IAs
  CLAUDE.md            só importa o AGENTS.md (+ o que for exclusivo do Claude)
  .gemini/settings.json  faz o Gemini ler o AGENTS.md
  .python-version      3.12
  pyproject.toml, uv.lock   dependências (uv)
  verificar.bat        verificação sem IA (PC ou notebook corporativo)
  docs/
    PROJECT_STATE.md   onde estamos e próximos passos
    DECISIONS_LOG.md   decisões (APROVADA / PROPOSTA)
    LEARNINGS.md       erros que viraram regra
    METRICS.md         métricas
    ANTI_GOALS.md      o que não vamos fazer
```

## Notebook corporativo (sem IA)
```powershell
git pull
uv sync
uv run [comando do app]     # ou dois cliques no verificar.bat
```
