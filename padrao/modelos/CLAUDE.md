@AGENTS.md

<!-- As instruções do projeto ficam no AGENTS.md (fonte única para Claude, Codex e Gemini).
     Abaixo, só o que for exclusivo do Claude Code: subagentes (.claude/agents), skills etc. -->

## Exclusivo do Claude Code

- Subagente revisor em `.claude/agents/revisor.md`: só lê e roda testes, nunca edita.
  Ao fim de tarefa grande, peça a revisão do diff antes de entregar.
