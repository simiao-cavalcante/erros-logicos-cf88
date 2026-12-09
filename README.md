# Erros lógicos na Constituição de 1988

Auditoria automatizada do texto vigente da Constituição Federal de 1988 e do ADCT, em busca de defeitos de técnica legislativa: remissões a dispositivos revogados ou inexistentes, faixas numéricas que se sobrepõem ou deixam lacunas, regras que não podem ser cumpridas, lapsos de redação e pontuação.

**Relatório interativo:** https://simiao-cavalcante.github.io/erros-logicos-cf88/

O ponto de partida é o estudo [*Formally detecting logical errors in US law*](https://lexifina.com/blog/logical-errors-in-us-law), da Lexifina, que afirma ter encontrado 2.365 erros lógicos no US Code e no Code of Federal Regulations.

**O que é prova formal aqui, e o que não é.** O estudo da Lexifina foi criticado porque suas “formalizações” em Lean guardam o texto da lei como strings e só provam checagens estruturais, enquanto as contradições são achadas por modelos de linguagem. A crítica é justa. Por isso este projeto declara cada camada pelo que ela é:

| Camada | Como é feita | O que pode afirmar |
|---|---|---|
| Estrutura, remissões, numeração, numerais | scripts em Python, **reconferidos em Lean** pelo kernel ([`lean/`](lean)) | o texto, *tal como extraído*, satisfaz a propriedade; o Lean não lê o HTML |
| Faixas numéricas (arts. 14, § 8º, 29, IV, e 29-A) | **transcritas à mão** para proposições em Lean | dada a tradução, sobreposição e lacuna estão provadas |
| Os outros quatro erros graves (arts. 135 e 144, § 8º-A, e ADCT, arts. 117 e 123) | achados pela leitura por modelo, depois **traduzidos à mão** para Lean, com âncoras nas palavras do texto oficial | dada a tradução, a consequência está provada |
| Pontuação das listas | scripts em Python | resultado reproduzível |
| Demais conflitos de sentido | leitura por modelo de linguagem (Claude), em duas passadas | candidatos; cada um conferido literalmente no texto oficial |
| Erros graves | conferência no texto publicado da emenda de origem | o trecho existe como citado |

Os oito erros graves têm prova em Lean. Três vieram dos scripts (remissões a dispositivo revogado) e cinco da leitura por modelo: os quatro de `CF88/Graves.lean` e a lacuna do art. 14, § 8º, que o Lean não achou sozinho, mas confirma depois da tradução manual. Nenhum achado foi validado por revisão jurídica independente; contestações são bem-vindas nas *issues*.

## Resultado

Texto analisado: compilação do Planalto em 9 de dezembro de 2026, com 3.383 dispositivos vigentes (artigos, parágrafos, incisos e alíneas).

| Verificação | Resultado |
|---|---|
| Numeração (LC 95/1998) | nenhuma duplicata nem salto real |
| Remissões internas conferidas | 1.025, das quais 1.014 apontam para dispositivo vigente |
| Pares numeral × extenso | 339, todos corretos |
| Achados confirmados | **78**, sendo **8 erros graves** e 70 lapsos |

### Os oito erros graves

São os que deixam um caso sem regra, remetem a algo que não existe ou impõem condição impossível de cumprir. Todos foram conferidos no texto publicado da emenda que os criou.

1. **CF, art. 144-A, § 5º (EC 142/2026).** Fala em “incisos I a VI do caput do art. 144”. A mesma emenda revogou o inciso III e criou o inciso VII (polícias municipais): a faixa cita o inciso revogado e deixa de fora o órgão novo.
2. **CF, art. 144, § 8º-A, II, “d” (EC 142/2026).** Exige que o Município tenha feito “a pactuação, prevista no inciso I deste parágrafo”. O inciso I trata de acreditação e não prevê pactuação.
3. **ADCT, art. 123 (EC 129/2023).** Assegura às permissões lotéricas “prazo de vigência adicional” sem dizer de quanto tempo.
4. **ADCT, art. 117 (EC 136/2025).** Condiciona todos os parcelamentos dos arts. 115, 116 e 116-A à vinculação do FPM, mas a mesma emenda estendeu esses parcelamentos a Estados, DF e consórcios, que não recebem FPM.
5. **ADCT, art. 121, parágrafo único (EC 126/2022).** Remete ao § 6º-B e aos limites do art. 107 do ADCT, artigo que a própria EC 126 mandou revogar.
6. **ADCT, art. 107-A, § 6º (EC 114/2021).** Exclui despesas dos limites do art. 107 do ADCT, já revogado.
7. **CF, art. 135 (EC 19/1998).** Remete às “Seções II e III deste Capítulo”; desde a EC 80/2014 a Defensoria Pública está na Seção IV e ficou fora da remissão.
8. **CF, art. 14, § 8º (texto original).** Regula o militar com “menos de dez anos” e com “mais de dez anos” de serviço; quem tem exatamente dez fica sem regra.

### Padrões que se repetem

- **Ponto final no meio da lista (44 casos).** Uma emenda acrescenta inciso ou alínea depois do último item e não troca o ponto final do anterior por ponto e vírgula. Só a EC 142/2026 fez isso seis vezes.
- **Remissões a “parágrafo único” renumerado** (arts. 28, 62, 134 e 169): emendas transformaram o parágrafo único em § 1º e as remissões antigas ficaram.
- **Faixas populacionais com defeito** (arts. 29, IV, “o”, e 29-A, incisos I, II e VI, da EC 58/2009): 1.350.000 e 100.000 habitantes cabem em duas faixas, enquanto 8.000.001 não cabe em nenhuma.
- **Normas de um único exercício no corpo permanente** (art. 165, § 22, e art. 212-A, XIV), que deveriam estar no ADCT.

A lista completa está em [`data/report.json`](data/report.json) e na tabela do relatório.

## Como funciona

```
HTML do Planalto ──► parse_cf.py ──► data/cf88.json (árvore de dispositivos vigentes)
                                       │
            ┌──────────────┬───────────┼──────────────┬──────────────────────┐
        checks.py       refs.py     numerals.py   leitura em paralelo      conferência
     numeração e      remissões     numeral ×     (data/chunks →          no texto da EC
     pontuação        internas      extenso        data/sem/*.json)        de origem
            └──────────────┴───────────┴──────────────┴──────► data/sem_verified.json
                                       │
                         consolidate.py + build_report_data.py ──► data/report.json
                                       │
                                build_page.py ──► docs/index.html (GitHub Pages)
```

1. **Estrutura.** `parse_cf.py` lê o HTML compilado, descarta o texto tachado (redações revogadas) e monta cada dispositivo com identificador estável, por exemplo `CF:art40:par1:incIII` ou `ADCT:art107-A:par6`, mais as notas de alteração (“Redação dada pela EC…”).
2. **Checagens determinísticas.**
   - `checks.py`: sequência de artigos, parágrafos, incisos e alíneas; parágrafo único ao lado de parágrafos numerados; pontuação das enumerações conforme a posição de cada item.
   - `refs.py`: extrai remissões absolutas (“§ 4º do art. 39”, “arts. 37, XI, e 39, § 4º”) e relativas (“inciso II do caput deste artigo”) e verifica se o alvo existe e está vigente.
   - `numerals.py`: confere “5 (cinco)”, “7,2% (sete inteiros e dois décimos por cento)” etc.
3. **Leitura semântica (modelo de linguagem).** O texto foi dividido em sete blocos (`data/chunks/`), lidos em paralelo por instâncias do Claude instruídas a procurar valores, regras e definições conflitantes. Os candidatos brutos estão em `data/sem/`. Uma segunda passada, também feita por modelo, releu cada candidato contra o texto e descartou os fracos: de cerca de 50, ficaram 24 (`data/sem_verified.json`). Essa camada não é determinística nem formal.
4. **Conferência.** Os achados graves foram checados no texto publicado da emenda de origem (`raw/emc/`), para separar erro da emenda de erro da compilação.

## Verificação em Lean

A pasta [`lean/`](lean) é um projeto Lean 4 que o GitHub compila a cada alteração ([Actions](../../actions)). Se uma prova falhar, a compilação falha.

- **`CF88/Dados.lean`** é gerado por `src/gen_lean.py` a partir de `data/cf88.json` e `data/refs.json`: os 3.460 dispositivos (com a máscara de vigência), as 1.025 remissões, os 614 grupos de numeração e os 186 pares numeral × extenso. A Action regenera o arquivo e falha se ele divergir dos JSON.
- **`CF88/Estrutura.lean`** prova, por `decide +kernel` (o kernel do Lean faz a conta, sem `native_decide`):
  - 3.383 dispositivos vigentes;
  - as 1.014 remissões válidas apontam para dispositivo existente e vigente, enquanto as 5 “a revogado” apontam para dispositivo revogado;
  - ADCT, arts. 107-A, § 6º, e 121, parágrafo único: as remissões ao art. 107 do ADCT apontam para dispositivo revogado;
  - art. 144-A, § 5º: a faixa “I a VI” contém o inciso III, revogado, e exclui o VII, vigente;
  - os 614 grupos de artigos, parágrafos, incisos e alíneas seguem a numeração da LC 95/1998;
  - os 186 numerais por extenso conferem, lidos por um leitor de números em português escrito em Lean.
- **`CF88/Faixas.lean`** traduz à mão dispositivos com faixas numéricas e prova, com `omega`:
  - art. 14, § 8º: exatamente dez anos de serviço é o único caso sem regra;
  - art. 29-A: 100.000 habitantes cabe nos incisos I e II; 8.000.001 não cabe em nenhum, sendo a única população sem faixa;
  - art. 29, IV: 1.350.000 habitantes cabe nas alíneas “n” e “o”, único ponto comum; as 24 alíneas cobrem todas as populações.
- **`CF88/Graves.lean`** formaliza os quatro erros graves que só a leitura por modelo tinha apontado. Cada seção tem a tradução da norma em definições do Lean e âncoras que amarram essa tradução às palavras do texto oficial, trazidas do HTML do Planalto para `Dados.lean`:
  - **art. 144, § 8º-A, II, “d” (EC 142/2026):** o inciso I não usa nenhuma palavra da família de “pactuação”, que só aparece na própria alínea “d”. Lidas as alíneas como cumulativas, nenhum Município é elegível para criar polícia municipal, por mais que cumpra as alíneas “a” a “c”;
  - **ADCT, art. 123 (EC 129/2023):** o artigo tem só o caput, sem algarismo, número por extenso ou unidade de tempo. Para o mesmo instrumento, qualquer data posterior ao término cabe na norma, que portanto não fixa quando a permissão acaba;
  - **ADCT, art. 117 (EC 136/2025):** os arts. 115 e 116-A dão o parcelamento a Estados, DF, Municípios e consórcios, enquanto o art. 159, I, “b”, reserva o FPM aos Municípios. Só os Municípios conseguem formalizar o parcelamento;
  - **art. 135 (EC 19/1998):** os títulos das Seções vêm do HTML, onde os antigos estão riscados e onde a nota de cada título indica a emenda de origem. Em 1998, “Seções II e III” alcançava a Defensoria Pública, que desde a EC 80/2014 está na Seção IV e ficou fora da remissão.

Os teoremas dependem só dos axiomas padrão do Lean (`propext`, `Quot.sound`, `Classical.choice`). Testes de mutação quebram, cada um, o teorema correspondente: alterar um numeral, abrir um salto na numeração, trocar o alvo de uma remissão, revogar o inciso VII do art. 144, pôr “pactuação” no inciso I do § 8º-A, dar um prazo de cinco anos ao ADCT, art. 123, dar FPM aos Estados no art. 159 ou devolver a Defensoria à Seção III. Nos casos de tradução manual, quem quebra é a âncora: ela denuncia quando a tradução deixa de bater com a letra.

**Limite.** O Lean garante a conta, não a extração nem a tradução. Se o parser leu errado o HTML, ou se a tradução de uma norma estiver errada, a prova vale para o dado errado. As traduções são leituras jurídicas (por exemplo, que as alíneas do § 8º-A são cumulativas, ou que só pode vincular o FPM quem tem cota nele) e é nelas que uma contestação deve mirar. O Lean também não achou nenhum erro sozinho: ele confirma os que os scripts e a leitura por modelo apontaram.

```bash
cd lean && lake build   # requer elan (https://github.com/leanprover/elan)
```

## Reproduzir

Requer Python 3.10+.

```bash
pip install -r requirements.txt
./run.sh
```

`run.sh` baixa o texto do Planalto se `raw/cf88.htm` não existir, roda todas as etapas determinísticas, gera `docs/index.html`, regenera os dados em Lean e, se o `lake` estiver instalado, compila as provas. A leitura semântica não é refeita pelo script: ela entra pelo arquivo `data/sem_verified.json`, revisado manualmente.

## Estrutura

```
src/        scripts do pipeline
raw/        HTML do Planalto (Constituição e emendas consultadas)
data/       árvore de dispositivos, remissões, achados e candidatos da leitura
report/     modelo da página (template.html) e imagem
docs/       site publicado no GitHub Pages
lean/       provas em Lean 4 (dados gerados + teoremas)
```

## Limites

- A base é a compilação do Planalto, não o Diário Oficial da União. Diferenças de compilação identificadas foram descartadas. Os achados graves foram conferidos no texto das emendas no próprio Planalto.
- Conflitos que dependem de doutrina ou jurisprudência para resolver ficaram de fora de propósito.
- Cada leitor cobriu um bloco com buscas pontuais no resto; conflitos entre partes distantes da Constituição podem ter escapado.
- “Erro grave” e “lapso” são classificações de técnica legislativa, não juízo sobre validade ou eficácia das normas.

## Próximos passos

- Aplicar os mesmos verificadores a uma PEC em tramitação, antes da promulgação.
- Estender o pipeline a leis extensas, como a Lei 14.133/2021, o CTN e o CPC.

Contribuições são bem-vindas: abra uma *issue* para apontar um falso positivo, um erro não detectado ou uma melhoria no parser.

## Licença

Código e provas sob licença [MIT](LICENSE). Os textos normativos em `raw/` são atos oficiais e não são protegidos por direitos autorais (Lei 9.610/1998, art. 8º, IV).
