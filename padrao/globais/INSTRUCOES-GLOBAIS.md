# Instruções globais do Pacini (valem para todos os projetos)

## Ao abrir um projeto
1. Verifique se existem `AGENTS.md` e `docs/PROJECT_STATE.md` na raiz do projeto.
2. **Se não existirem:** não faça nenhuma outra tarefa antes. Avise: "Este projeto ainda não está no
   padrão multi-IA" e proponha a migração seguindo `C:\Dev\Claude-Skills\padrao\MIGRACAO.md`.
   Só pule a migração se o Pacini disser explicitamente que é para pular.
3. **Se existirem:** leia os dois e diga em até 3 linhas onde estamos e qual é o próximo passo,
   antes de mexer em qualquer coisa.

## Sempre
- Python: use `uv` (`uv sync`, `uv run`, `uv add`). Nunca `pip install` direto. Versão padrão: 3.12.
- Projetos ficam em `C:\Dev\<projeto>`. Nada em `C:\Windows\system32` nem no OneDrive.
- O que importa fica no repositório (AGENTS.md e docs/), não na memória do chat.
- Português simples: o Pacini não é programador.
