# [NOME DO PROJETO]

Instruções para qualquer IA (Claude Code, Codex, Gemini) que trabalhe neste repositório.
Este é o arquivo único de instruções: CLAUDE.md e .gemini/settings.json apontam para cá.

## O projeto

- **O que faz:** [uma ou duas frases]
- **Quem usa:** [ex.: Pacini; equipe de planejamento; Carolina]
- **Onde roda:** PC de casa (desenvolvimento) e notebook corporativo (produção, sem IA)

## Como rodar

```powershell
uv sync                      # monta o ambiente (Python 3.12, definido em .python-version)
uv run [comando do app]      # ex.: uv run streamlit run app.py
uv run pytest                # testes
```

Use só comandos que existem neste repositório. Nunca invente scripts nem flags.
Nunca use `pip install` direto: dependências entram com `uv add <pacote>`.

## Estrutura

[pastas principais e o que cada uma contém]

## Regras do projeto

[regras de negócio e técnicas específicas deste projeto]

---

## Protocolo multi-IA (igual em todos os projetos)

### Início de sessão
1. Leia este arquivo e `docs/PROJECT_STATE.md`.
2. Antes de mexer em qualquer coisa, diga em até 3 linhas: onde estamos e qual é o próximo passo.
3. Rode `git status -sb`. Se houver mudança não salva de outra sessão, pergunte antes de continuar.

### Direção do projeto
- Só o Pacini muda a direção. Mudança de rumo, nova dependência importante ou novo escopo:
  registre como **PROPOSTA** em `docs/DECISIONS_LOG.md` e espere o OK.
- Respeite `docs/ANTI_GOALS.md`. Não sugira de novo o que já está lá.
- Uma IA por vez em cada branch. A passagem de uma IA para outra é um commit.

### Durante o trabalho
- Tarefa grande: antes de codar, faça até 3 perguntas e mostre um plano com os arquivos
  que vai alterar e como vamos saber que ficou pronto. Espere o OK. Trabalhe numa branch, nunca na main.
- Antes de corrigir um bug, reproduza-o e mostre a reprodução.
- Não reformate nem altere arquivos fora da tarefa. Preserve mudanças não commitadas do Pacini.
- Se mudar uma função usada em outros lugares, atualize quem a chama e os testes juntos.
- Para bibliotecas pouco usadas, confira a versão instalada e a documentação oficial antes de codar.

### Verificação
- Nunca diga "pronto" sem mostrar a saída real dos testes ou um print do app rodando.
- Se um teste falhar, tente corrigir no máximo 3 vezes; depois pare e explique em linguagem simples.
- É proibido editar, pular ou enfraquecer um teste para fazê-lo passar, e também adicionar sleep ou retry.
- O relatório separa três listas: passou, falhou e NÃO TESTADO.

### Fim de sessão (fechamento padrão)
1. Atualize `docs/PROJECT_STATE.md` (onde estamos, próximos passos).
2. Registre decisões em `docs/DECISIONS_LOG.md` e erros que viraram regra em `docs/LEARNINGS.md`.
3. Entregue em português simples: arquivos alterados; comandos de verificação rodados e o resultado
   de cada um; o que não foi testado e por quê; pendências ou riscos; o comando exato para rodar
   no notebook corporativo.
4. Faça commit. Nada fica só na memória do chat.

### Comunicação
- Português simples. O Pacini não é programador: explique o "o quê" e o "por quê", não só o "como".
- Comentários de código em português.
