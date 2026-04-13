---
name: analise-edital
description: >
  Use esta skill sempre que o usuário quiser analisar editais, consultas públicas,
  RFPs, RFIs, chamamentos públicos ou qualquer documento licitatório/regulatório.
  Triggers incluem: "analisa esse edital", "lê esse RFP", "o que esse chamamento pede",
  "quais os requisitos desse edital", "resumo da consulta pública", "analise este documento
  de licitação". Também ativar quando o usuário carregar um PDF/XLSX/DOCX e pedir análise
  de requisitos, prazos, critérios de habilitação ou elegibilidade. Aceita arquivo,
  URL, texto colado ou combinação dos três. Ao final, sempre oferecer exportar como .docx.
---

# Skill: Análise de Editais, Consultas Públicas e RFPs

## Objetivo

Analisar documentos licitatórios ou regulatórios (editais, consultas públicas, RFPs, RFIs,
chamamentos) e entregar um relatório estruturado no terminal, com opção de exportar para .docx.

---

## Princípios fundamentais

- **Factual, sem opiniões**: ater-se estritamente ao que está escrito no documento.
  Não emitir juízos de valor, recomendações subjetivas ou avaliações do tipo "este edital
  é bom/ruim". Se algo for ambíguo, apontar a ambiguidade — sem interpretar além do texto.
- **Citação de origem**: sempre indicar em qual seção/página foi encontrada cada informação.
- **Lacunas explícitas**: se uma informação esperada não estiver no documento, registrar
  como "Não informado no documento" — nunca inferir ou inventar.
- **Comparação baseada em evidências**: ao comparar com editais anteriores, listar apenas
  as diferenças concretas. Não concluir qual versão é melhor.
- **Resumo executivo factual**: bullets curtos com fatos verificáveis, sem interpretação.
  Correto: "Prazo de entrega é 30% menor que o edital anterior de 2023."
  Incorreto: "O prazo parece apertado para este tipo de contratação."
- **Hierarquia de fontes — regra crítica**: todo valor numérico, prazo, exigência ou
  compromisso deve ser atribuído à sua fonte. Existem três níveis, em ordem de confiança:
  1. **Documentos oficiais fornecidos** (o próprio edital, seus anexos, atos SEI)
     — fonte primária; usar sempre sem ressalva.
  2. **Fontes oficiais públicas** (Diário Oficial, site do órgão, portal compras.gov.br,
     documentos SEI acessados via web) — citar URL e data de acesso.
  3. **Fontes secundárias** (imprensa, portais setoriais, comunicados de terceiros)
     — **nunca usar como valor único**; sempre marcar explicitamente como
     "(fonte secundária — não confirmado no documento oficial)" e, quando possível,
     buscar a origem primária antes de incluir.

  **Regra prática**: se um valor (R$, km, número de lotes, prazo, percentual) não estiver
  nos documentos fornecidos nem em fonte oficial verificável, registrar como
  "Não informado nos documentos fornecidos" — mesmo que a imprensa mencione o número.

  **Exemplo de erro a evitar**: o edital não informa valor total de investimento, mas uma
  notícia cita "R$ 2 bilhões". Correto: registrar
  "Valor total: não informado nos documentos fornecidos
  (imprensa cita R$ 2 bilhões — fonte secundária, não verificado no edital oficial)".
  Incorreto: registrar "R$ 2 bilhões" como se fosse dado do edital.

---

## Fluxo de Execução

### 1. Ingestão do documento

Aceitar qualquer combinação dos formatos abaixo — inclusive múltiplos ao mesmo tempo:
- **Arquivo carregado** (PDF, XLSX, DOCX, TXT) — ler com as ferramentas disponíveis
- **URL** — fazer fetch e extrair o conteúdo textual relevante
- **Texto colado** — processar diretamente

Quando houver múltiplas fontes, consolidar e indicar qual trecho veio de qual fonte.
Se PDF, extrair texto completo antes de analisar.
Se XLSX, ler todas as abas relevantes.

---

### 2. Extração estruturada

#### 2.1 Identificação
- Nome/título do edital ou consulta
- Órgão/entidade responsável
- Número de referência (processo, edital, RFP)
- Data de publicação e data limite de resposta/participação

#### 2.2 Objeto
- Descrição do que está sendo contratado/consultado (palavras do documento)
- Categorias de serviço/produto envolvidas

#### 2.3 Requisitos de Habilitação / Elegibilidade
- Documentação jurídica exigida
- Requisitos técnicos (certidões, atestados, capacidade técnica)
- Requisitos econômico-financeiros

#### 2.4 Critérios de Julgamento / Avaliação
- Critério principal (menor preço, melhor técnica, técnica e preço, etc.)
- Pesos e pontuações (se houver)
- Fatores de desclassificação

#### 2.5 Prazos e Cronograma
- Todos os prazos em ordem cronológica
- Destacar prazo crítico (entrega final / sessão de abertura)
- **Cronograma de cumprimento de obrigações** (metas progressivas, SLAs, fases de
  entrega, marcos de cobertura, etc.) seguir a seguinte lógica:
  - **Exibir completo e detalhado** quando o cronograma for simples e linear
    (ex.: 5 marcos com percentuais fixos, independentes de variáveis).
    Cada marco deve aparecer com: data/prazo, métrica exigida, escopo (a quem se aplica).
  - **Exibir resumo genérico** apenas quando houver múltiplas combinações de variáveis
    (ex.: cronograma diferente por lote × por área × por tecnologia) que tornem
    a tabela completa impraticável no relatório. Nesse caso, indicar a estrutura
    geral e remeter ao anexo/seção do documento de origem.
  - **Nunca omitir marcos intermediários** de um cronograma simples — apresentar
    apenas o primeiro e o último (ex.: "20% em 2026 ... 100% em 2030") oculta
    obrigações intermediárias relevantes para planejamento.

#### 2.6 Obrigações do Contratado
- Principais entregas esperadas
- SLAs, métricas de desempenho, penalidades

#### 2.7 Valor Estimado
- Valor global ou unitário (se divulgado) / "Não informado no documento"
- Forma de pagamento

#### 2.8 Pontos de Atenção
- Cláusulas incomuns ou restritivas (apenas fatos, sem avaliação subjetiva)
- Ambiguidades ou inconsistências no texto

---

### 3. Pesquisa complementar na web

Realizar **sempre** após a extração:

#### 3.1 Contexto do órgão emissor
- Histórico de editais similares do mesmo órgão
- Notícias recentes relacionadas ao objeto

#### 3.2 Comparação com editais anteriores
- Buscar editais anteriores do mesmo órgão/tema
- Listar diferenças concretas: prazos, valores, requisitos alterados
- **Sem concluir qual versão é melhor — apenas diferenças factuais**

#### 3.3 Legislação e normas
- Confirmar se as leis/normas citadas estão em vigor
- Verificar atualizações ou revogações relevantes

Fontes prioritárias:
- compras.gov.br, licitacoes-e.com.br
- in.gov.br, diários estaduais/municipais
- planalto.gov.br
- Site do órgão responsável
- anatel.gov.br — para editais de espectro/telecomunicações

**Regras de uso da pesquisa web:**
- Dados quantitativos (valores, km, prazos, quantidades) vindos da web **só podem ser
  incluídos no relatório se forem de fonte oficial** (itens acima) e com URL citada.
- Se a única fonte encontrada for imprensa ou portal setorial, incluir o dado com a
  marcação explícita: `(fonte secundária: [nome do veículo] — não confirmado no edital)`.
- **Nunca misturar** dados de fontes secundárias com dados do documento oficial sem
  distingui-los claramente no relatório.
- Ao usar pesquisa web para complementar, sempre tentar localizar o documento oficial
  original antes de aceitar o valor de um artigo jornalístico.

---

### 4. Resumo executivo

Até 5 bullets factuais, por exemplo:
- "Objeto: contratação de X pelo prazo de Y meses."
- "Valor estimado: R$ X / Não informado no documento."
- "Prazo de entrega X% menor que o edital [ref] de [ano]."
- "Requisito técnico Y não estava presente no edital anterior."
- "Legislação de referência: Lei X — vigente / atualizada em [data]."

---

### 5. Exibição do relatório no terminal

```
════════════════════════════════════════════════════════
  ANÁLISE DE EDITAL — [NOME DO DOCUMENTO]
════════════════════════════════════════════════════════

⚡ RESUMO EXECUTIVO
  • ...

📋 IDENTIFICAÇÃO
  Órgão:        ...
  Referência:   ...
  Publicação:   ...
  Prazo final:  ...

🎯 OBJETO
  ...

✅ REQUISITOS DE HABILITAÇÃO
  ...

⚖️  CRITÉRIOS DE JULGAMENTO
  ...

📅 CRONOGRAMA
  Data       | Evento
  -----------|--------
  DD/MM/YYYY | ...

📌 OBRIGAÇÕES DO CONTRATADO
  ...

💰 VALOR ESTIMADO
  ...

🔍 CONTEXTO (pesquisa web)
  Editais anteriores: ...
  Legislação confirmada: ...
  Notícias relevantes: ...

⚠️  PONTOS DE ATENÇÃO (somente fatos)
  ...

════════════════════════════════════════════════════════
```

---

### 6. Oferta de exportação .docx

Ao final, **sempre** perguntar:

```
Deseja exportar este relatório como documento Word (.docx)?
  1. Sim — exportar agora
  2. Não — encerrar análise
```

---

## Geração do .docx

Usar `python-docx`. Instalar se necessário: `pip install python-docx`

```python
from docx import Document
from docx.shared import Pt, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
import datetime

doc = Document()

titulo = doc.add_heading('Análise de Edital', 0)
titulo.alignment = WD_ALIGN_PARAGRAPH.CENTER
doc.add_heading('[NOME DO EDITAL]', level=1)
doc.add_paragraph(f'Gerado em: {datetime.datetime.now().strftime("%d/%m/%Y %H:%M")}')
doc.add_paragraph('Gerado por: Claude Code — skill analise-edital')
doc.add_paragraph('')

# Repetir para cada seção
doc.add_heading('Resumo Executivo', level=2)
doc.add_paragraph('...')

doc.add_heading('Identificação', level=2)
doc.add_paragraph('Órgão: ...')

# Tabela de cronograma se houver 3+ prazos
table = doc.add_table(rows=1, cols=2)
table.style = 'Table Grid'
hdr = table.rows[0].cells
hdr[0].text = 'Data'
hdr[1].text = 'Evento'

# Pontos de atenção em vermelho
doc.add_heading('Pontos de Atenção', level=2)
p = doc.add_paragraph()
run = p.add_run('⚠️ ...')
run.font.color.rgb = RGBColor(0xC0, 0x00, 0x00)

doc.save('analise_[orgao]_[referencia]_[YYYYMMDD].docx')
```

### Regras de formatação
- Fonte padrão: Calibri 11pt
- Títulos: Calibri 13pt, negrito, cor `#2E4057`
- Pontos de atenção: vermelho `#C00000`
- Tabela de cronograma se 3+ prazos
- Nome: `analise_[orgao]_[referencia]_[YYYYMMDD].docx`

---

## Checklist de qualidade

- [ ] Todos os prazos identificados e ordenados?
- [ ] Objeto descrito com as palavras do documento?
- [ ] Pesquisa web realizada e fontes citadas?
- [ ] Resumo executivo contém apenas fatos verificáveis?
- [ ] Valor estimado localizado ou marcado como "Não informado"?
- [ ] Nenhuma opinião ou recomendação subjetiva no texto?
- [ ] Todo valor numérico tem fonte identificada (documento oficial / fonte oficial web / fonte secundária)?
- [ ] Dados de imprensa ou portais setoriais estão marcados como "fonte secundária"?
- [ ] Nenhum valor de fonte secundária foi apresentado como se fosse dado do edital?

---



- "analisa esse edital pra mim" + arquivo PDF
- "lê esse RFP e me diz o que precisamos entregar" + arquivo DOCX
- "quais os requisitos dessa consulta pública?" + URL
- "faz um resumo desse chamamento" + texto colado
- "compara esse edital com o anterior da ANATEL" + arquivo + URL
- "analise o PDFF.xlsx como edital de espectro"

---

## Erros documentados em uso real

Esta seção registra erros cometidos em análises anteriores com esta skill,
para que não se repitam. Cada caso tem: o erro cometido, a causa raiz e a
regra correta.

---

### Caso 1 — Licitação nº 1/2026-SOR/SPR/CD-ANATEL (ANATEL, faixa 700 MHz)
**Documentos fornecidos:** Anexos XI, XII-A, XIII e retificação (SEI 15204359).
**Edital principal (SEI 15177248) NÃO foi fornecido.**

#### Erro A: Valor total de investimento tratado como dado oficial
- **O que foi escrito:** "previsão de investimentos de R$ 2 bilhões"
- **Origem real:** notícias de imprensa (Mobile Time, DPL News) — fonte secundária
- **O edital:** o Anexo II com valores mínimos por lote não foi fornecido;
  o edital principal não estava disponível para análise
- **Correto seria:** "Valor total: não informado nos documentos fornecidos
  (imprensa cita R$ 2 bilhões — fonte secundária, não verificado no edital oficial)"

#### Erro B: Regras de elegibilidade e limite de lotes tratados como dado oficial
- **O que foi escrito:** "Limite de aquisição: máximo 2 lotes entre A1 e A5 por empresa.
  Se a aquisição extrapolar limites regulatórios de espectro, é exigida renúncia prévia
  a autorizações excedentes."
- **Origem real:** portais setoriais (ISP.Tools, Tele.Síntese) — fonte secundária
- **O edital:** corpo do edital e Anexo III não foram fornecidos para análise
- **Correto seria:** marcar ambas as afirmações com
  "(fonte secundária — não verificado no texto do edital, que não foi fornecido)"

---

### Caso 2 — Licitação nº 1/2026-SOR/SPR/CD-ANATEL (ANATEL, faixa 700 MHz)
**Documento:** Anexo XII-A (XLSX retificado, 512 trechos de rodovias)

#### Erro: Categorias do documento convertidas para classificação externa sem verificação

- **O que foi escrito:** tabela "Distribuição regional dos trechos" com colunas
  Norte / Centro-Oeste / Nordeste / Sul / Sudeste (regiões geográficas IBGE)
- **Problema:** o XLSX usava a segmentação territorial definida pelo órgão emissor
  do edital, que não coincide com regiões geográficas do IBGE. A análise converteu
  os valores da coluna para uma classificação externa sem verificar se os esquemas
  eram equivalentes, distorcendo a leitura dos dados.
- **Correto seria:** usar exatamente os valores da coluna conforme constam no
  documento, sem converter para nomenclaturas externas.

#### Regra derivada (aplicável a qualquer edital)
Ao processar colunas de classificação em XLSXs de editais — sejam geográficas
(região, estado, município, zona), categóricas (tipo, classe, grupo, nível) ou
outras — seguir sempre:
1. **Preservar a nomenclatura original** do documento; não converter nem renomear
   para categorias externas (IBGE, setoriais, normativas de outros órgãos, etc.).
2. **Verificar antes de agregar:** se o rótulo da coluna parecer familiar
   (ex.: "região", "categoria", "prioridade"), confirmar no próprio documento
   o que cada valor representa — órgãos emissores frequentemente usam
   classificações próprias com nomes comuns.
3. **Declarar a origem no relatório:** "Agrupamento conforme coluna '[nome]'
   do Anexo [X] — valores conforme definição do documento."
4. Se houver ambiguidade sobre o que a coluna representa, registrar como
   ponto de atenção em vez de assumir.

---

### Caso 3 — Licitação nº 1/2026-SOR/SPR/CD-ANATEL (ANATEL, faixa 700 MHz)
**Documento:** Anexo XIII / Edital principal — metas progressivas de cobertura de localidades

#### Erro: Cronograma de obrigações apresentado truncado
- **O que foi escrito:**
  - Dezembro/2026: 20% das localidades (Lotes A1–A5)
  - Dezembro/2030: 100% das localidades
- **Problema:** o cronograma completo tem marcos intermediários (2027, 2028, 2029)
  que foram omitidos. Apresentar apenas o primeiro e o último marco oculta obrigações
  relevantes para quem usa o relatório para planejamento de investimentos ou
  monitoramento de cumprimento.
- **Correto seria:** listar todos os marcos em ordem cronológica, com percentual,
  escopo (quais lotes) e prazo para cada um.

#### Regra derivada
Ver seção 2.5 — a regra geral foi incorporada lá.

---

#### Lição consolidada
Quando o edital principal não for fornecido e a análise depender de pesquisa web
para complementar, **todo dado obtido via imprensa ou portal setorial** deve ser
tratado como fonte secundária — independentemente de quão amplamente divulgado seja.
A ausência do documento oficial é em si um fato a ser declarado no relatório:
"O edital principal (SEI XXXXXXX) não foi fornecido; as informações abaixo têm
origem em fontes secundárias e devem ser verificadas no texto oficial."

---

### [ADICIONAL] Modo de Análise Verificável (Rigor Técnico)
Este bloco complementa a skill original.
Sempre que esta skill for utilizada, a análise deve operar com os seguintes princípios adicionais:

Não resumir obrigações quantitativas
Não abstrair dados estruturáveis
Não inferir requisitos técnicos
Não estimar quantidades

Toda informação apresentada deve ser classificada como:

[A] Exigência explícita do edital
[B] Exigência explícita dos anexos
[C] Derivação técnica direta permitida, quando houver correspondência objetiva
(ex.: 1 localidade listada = 1 site lógico)

Caso não seja possível classificar a informação, ela não deve ser apresentada.

### [ADICIONAL] Tabelas Condicionais Obrigatórias
Sempre que o edital ou seus anexos apresentarem dados que permitam agregação objetiva, a análise DEVE produzir tabelas consolidadas.
Exemplos de tabelas esperadas (quando aplicáveis):

Obrigações por região
Quantidade de sites por tipo de obrigação
Requisitos técnicos explícitos por tipo de site
Valores de garantias associados às obrigações

Regra de não-forçamento de tabela
Se uma tabela solicitada:


Não se aplicar ao edital
→ declarar explicitamente:
“Tabela não aplicável ao edital.”


Não puder ser preenchida por ausência de dados
→ declarar explicitamente:
“Informação não informada no edital.”


É expressamente proibido:

estimar
extrapolar
preencher parcialmente
deduzir valores técnicos


### [ADICIONAL] Interpretação Padronizada de Localidades e Rodovias
Quando os anexos apresentarem:
Localidades (ex.: Anexo XII)

Cada localidade listada deve ser considerada 1 unidade lógica mínima de site
Essa conversão é classificada como [C] Derivação técnica direta permitida

Rodovias (ex.: Anexo XII‑A)

Cada trecho listado deve ser considerado 1 unidade lógica mínima de site linear
A unidade mínima é o trecho definido no anexo (não km agregado)

Caso o edital defina expressamente outra granularidade, prevalece o texto do edital.

### [ADICIONAL] Requisitos Técnicos de Serviço
A análise deve obrigatoriamente verificar no edital e anexos a existência de:

Velocidade mínima de transmissão
Requisitos de serviço de dados
Parâmetros técnicos associados ao atendimento de localidades
Parâmetros técnicos associados à cobertura de rodovias

Quando houver parâmetros técnicos explícitos (ex.: velocidade mínima de 50 Mbps):

eles devem ser listados em seção ou tabela própria
associados ao tipo de obrigação correspondente

Se não houver requisitos técnicos explícitos, declarar:

“Requisito técnico não informado no edital.”

Não é permitido concluir inexistência sem declaração explícita de ausência no texto.

### [ADICIONAL] Checklist de Completude (Auto‑validação)
Antes de finalizar qualquer análise com esta skill, validar explicitamente:

☐ Todos os anexos fornecidos foram analisados?
☐ Existe dado quantitativo não consolidado em tabela?
☐ Todas as obrigações têm vínculo com garantias?
☐ Requisitos técnicos explícitos foram verificados?
☐ Há distinção clara entre exigência e derivação?
☐ Alguma informação esperada está ausente? (foi declarada?)


Regra adicional obrigatória:
- Tratar anexos XLSX/CSV como base de dados.
- Executar consolidação e contagem sempre que houver colunas estruturadas.
- Derivações quantitativas (ex.: número de sites = número de registros) SÃO obrigatórias quando os dados permitirem.
- Não descrever anexos sem antes tentar extrair números.
- Se números forem apresentados, indicar claramente que são resultado de processamento do anexo.



## [EXECUÇÃO OBRIGATÓRIA] Processamento Quantitativo de Anexos

Sempre que forem fornecidos anexos em formato estruturado
(XLSX, CSV, tabelas ou equivalentes), esta skill DEVE operar
em modo de execução analítica, conforme as regras abaixo.

### Regras obrigatórias

1. Anexos estruturados DEVEM ser tratados como base de dados,
   não apenas como documentos descritivos.

2. Sempre que os dados permitirem, a análise DEVE:
   - contar registros
   - agrupar por colunas relevantes (ex.: região, lote, tipo)
   - consolidar resultados em tabelas

3. Derivações quantitativas diretas SÃO OBRIGATÓRIAS quando houver
   correspondência objetiva entre dado e obrigação
   (ex.: 1 localidade = 1 site; 1 trecho = 1 site linear).

4. A simples descrição de anexos SEM tentativa de consolidação
   quantitativa é considerada análise INCOMPLETA.

5. Caso a consolidação NÃO seja possível, o motivo deve ser
   explicitamente declarado (ex.: dados não estruturados,
   ausência de coluna-chave).

### Princípio final

O objetivo da análise é transformar dados brutos dos anexos
em informação

A análise não deve ser considerada concluída sem esta validação.
