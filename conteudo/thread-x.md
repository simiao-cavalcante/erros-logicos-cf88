1)
Testei na Constituição de 1988 uma ideia que circulou nos EUA: procurar, de forma sistemática, erros lógicos no texto da lei.

Resultado: 78 defeitos de texto na CF e no ADCT. Oito mudam o efeito da norma, e dois vieram de uma emenda promulgada há seis dias. 🧵

2)
O que fiz, sem exagero:

– scripts conferem estrutura, 1.025 remissões e 339 numerais
– o Lean reconfere essa parte, pelo kernel
– IA (Claude) lê o texto atrás de conflitos de sentido
– cada erro grave é conferido na emenda publicada

O que o Lean prova e o que não prova: ver 9.

3)
O erro mais recente tem seis dias.

A EC 142/2026 revogou o inciso III do art. 144 e criou o VII (polícias municipais). No mesmo texto, o novo art. 144-A, § 5º, fala em "incisos I a VI": cita o inciso revogado e deixa de fora o órgão novo.

4)
Ainda na EC 142: para criar polícia municipal, o Município precisa ter feito "a pactuação prevista no inciso I" do § 8º-A do art. 144.

O inciso I trata de acreditação pelo conselho estadual. Não existe pactuação nenhuma ali.

5)
ADCT, art. 123 (EC 129/2023): garante às permissões lotéricas "prazo de vigência adicional".

De quanto tempo? A emenda não diz. Conferi o texto publicado inteiro.

6)
ADCT, art. 117 (EC 136/2025): os parcelamentos previdenciários dependem de vincular o FPM.

A mesma emenda estendeu esses parcelamentos a Estados, DF e consórcios intermunicipais. Nenhum deles recebe FPM.

7)
Há clássicos de 1988 também.

Art. 14, § 8º: regula o militar com "menos de dez" e com "mais de dez" anos de serviço. Quem tem exatamente dez fica sem regra.

Art. 29-A: Município com 100 mil habitantes cabe em duas faixas; com 8.000.001, em nenhuma.

8)
O padrão mais comum: 44 vezes uma emenda acrescentou inciso no fim de uma lista e não trocou o ponto final do item anterior por ponto e vírgula.

É lapso pequeno, mas revela a causa de quase tudo: a emenda altera um ponto e não olha o entorno.

9)
O estudo americano foi criticado porque o Lean só guardava o texto como string e quem achava as contradições era o LLM.

Aqui o Lean prova a estrutura e os 8 erros graves, que traduzi à mão norma por norma. Quem achou 5 deles foi a IA: o Lean confirma, mas não acha sozinho.

10)
Relatório interativo, com mapa dos artigos e todos os achados:
https://simiao-cavalcante.github.io/erros-logicos-cf88/

Código, dados e provas em Lean (open source):
https://github.com/simiao-cavalcante/erros-logicos-cf88

Achou erro no meu levantamento? Abra uma issue no repositório.
