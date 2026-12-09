/-
  Os quatro erros graves que a leitura por IA encontrou, agora formalizados.

  COMO LER ESTE ARQUIVO
  Cada seção tem duas partes:
  1. A TRADUÇÃO: a norma vira definições do Lean (tipos, funções, proposições). Foi feita à mão,
     por leitura do texto, e é onde mora a interpretação. Quem discordar deve contestar a definição.
  2. AS ÂNCORAS: teoremas que amarram a tradução às palavras do texto oficial, extraídas do HTML do
     Planalto para `CF88/Dados.lean`. Elas não provam que a tradução está certa; provam que ela não
     contradiz a letra (por exemplo, que o inciso I não usa a palavra "pactuação").
  Dada a tradução, a conclusão de cada seção é verificada pelo kernel.
-/
import CF88.Estrutura

namespace CF88.Graves
open CF88 CF88.Dados

/-- Alguma palavra da lista começa com o prefixo. -/
def algumaComeca (pre : String) (ws : List String) : Bool := ws.any (·.startsWith pre)

/-! ## 1. CF, art. 144, § 8º-A, II, "d" (EC 142/2026)

§ 8º-A: "Os Municípios poderão constituir polícias municipais (...), obedecido o seguinte:
I – será realizada a acreditação periódica pelo conselho estadual (...);
II – para a criação da polícia municipal, são elegíveis os Municípios que:
  a) demonstrem capacidade financeira (...); b) demonstrem o cumprimento integral da legislação (...);
  c) realizem a formação (...); d) já tenham realizado a pactuação, prevista no inciso I deste
  parágrafo, que assegure a integração das ações (...);
III – é vedada a coexistência (...)". -/

/-- O que cada inciso do § 8º-A institui. -/
inductive Instituto
  | acreditacao | criteriosDeElegibilidade | vedacaoDeCoexistencia | pactuacao
  deriving DecidableEq, Repr

/-- TRADUÇÃO: o inciso I institui a acreditação, o II os critérios, o III a vedação. -/
def instituiInciso : Nat → List Instituto
  | 1 => [.acreditacao]
  | 2 => [.criteriosDeElegibilidade]
  | 3 => [.vedacaoDeCoexistencia]
  | _ => []

/-- ÂNCORA: no § 8º-A, só a alínea "d" do inciso II usa palavra da família de "pactuação";
    o inciso I fala em "acreditação" e não em pactuação. -/
theorem art144_8A_ancora :
    algumaComeca "pactua" p_cf144_8A_II_d = true ∧
    algumaComeca "pactua" p_cf144_8A_I = false ∧
    algumaComeca "acredita" p_cf144_8A_I = true ∧
    ([p_cf144_8A, p_cf144_8A_II, p_cf144_8A_II_a, p_cf144_8A_II_b, p_cf144_8A_II_c,
      p_cf144_8A_III].all (algumaComeca "pactua" · == false)) = true ∧
    ["inciso", "i", "deste", "parágrafo"].all (· ∈ p_cf144_8A_II_d) = true := by
  decide +kernel

/-- A condição da alínea "d": existir a pactuação "prevista no inciso I". -/
def condicaoD : Prop := Instituto.pactuacao ∈ instituiInciso 1

instance : Decidable condicaoD := by unfold condicaoD; infer_instance

/-- O inciso I não prevê pactuação: a alínea "d" remete a um ato que a Constituição não institui. -/
theorem art144_8A_d_remete_ao_vazio : ¬ condicaoD := by decide

/-- Situação de um Município diante das alíneas "a" a "c". -/
structure Municipio where
  capacidadeFinanceira : Bool
  cumpreLegislacaoDaGuarda : Bool
  realizaFormacao : Bool

/-- TRADUÇÃO: "são elegíveis os Municípios que: a); b); c); d)" — as alíneas são cumulativas
    (a enumeração não tem "ou"). A alínea "d" é lida literalmente, como `condicaoD`. -/
def elegivel (m : Municipio) : Prop :=
  m.capacidadeFinanceira = true ∧ m.cumpreLegislacaoDaGuarda = true ∧ m.realizaFormacao = true ∧ condicaoD

/-- Lido ao pé da letra, nenhum Município é elegível para criar polícia municipal,
    por melhor que cumpra as alíneas "a", "b" e "c". -/
theorem art144_8A_nenhum_municipio_elegivel (m : Municipio) : ¬ elegivel m :=
  fun h => art144_8A_d_remete_ao_vazio h.2.2.2

/-! ## 2. ADCT, art. 123 (EC 129/2023)

"Todos os termos de credenciamentos, contratos, aditivos e outras formas de ajuste de permissão
lotérica, em vigor (...), terão assegurado prazo de vigência adicional, contado do término do prazo
do instrumento vigente, independentemente da data de seu termo inicial." -/

/-- TRADUÇÃO: o novo termo final é o término do instrumento somado a um prazo adicional `d`
    (em dias), positivo porque é "adicional". O texto não impõe nenhuma outra restrição a `d`. -/
def conforme123 (termino d novoTermo : Nat) : Prop := d > 0 ∧ novoTermo = termino + d

/-- Algum prazo adicional leva a este novo termo. -/
def termoPermitido (termino novoTermo : Nat) : Prop := ∃ d, conforme123 termino d novoTermo

/-- ÂNCORA: o art. 123 tem só o caput, e o caput não traz algarismo, número por extenso nem
    unidade de tempo. Nada no texto fixa `d`. -/
def unidadesDeTempo : List String :=
  ["dia", "dias", "semana", "semanas", "mês", "meses", "ano", "anos", "prorrogável", "prorrogáveis"]

theorem adct123_ancora :
    dispositivosADCT123 = [i_adct123] ∧
    p_adct123.all (fun w => (valorPalavra w).isNone && w != "mil" && w != "milhão"
      && !w.toList.any Char.isDigit && !(unidadesDeTempo.contains w)) = true ∧
    ["prazo", "vigência", "adicional"].all (· ∈ p_adct123) = true := by
  decide +kernel

/-- Para o mesmo instrumento, o texto admite termos finais diferentes: não determina quando a
    permissão acaba. Qualquer data posterior ao término cabe na norma. -/
theorem adct123_termo_indeterminado (termino : Nat) :
    ∃ n₁ n₂, n₁ ≠ n₂ ∧ termoPermitido termino n₁ ∧ termoPermitido termino n₂ :=
  ⟨termino + 1, termino + 2, by omega, ⟨1, by unfold conforme123; omega⟩, ⟨2, by unfold conforme123; omega⟩⟩

theorem adct123_qualquer_data_posterior (termino novoTermo : Nat) (h : novoTermo > termino) :
    termoPermitido termino novoTermo :=
  ⟨novoTermo - termino, by unfold conforme123; omega⟩

/-! ## 3. ADCT, art. 117 (EC 136/2025)

Arts. 115, 116 e 116-A: autorizam o parcelamento de débitos previdenciários dos Estados, do DF e
dos Municípios (115), dos Municípios (116) e dos consórcios públicos intermunicipais (116-A).
Art. 117: "A formalização dos parcelamentos de que tratam os arts. 115, 116 e 116-A (...) ficará
condicionada à autorização de vinculação do Fundo de Participação dos Municípios (...)".
CF, art. 159, I: "a) (...) ao Fundo de Participação dos Estados e do Distrito Federal;
b) (...) ao Fundo de Participação dos Municípios". -/

inductive Ente | estado | distritoFederal | municipio | consorcioIntermunicipal
  deriving DecidableEq, Repr

/-- TRADUÇÃO dos arts. 115, 116 e 116-A do ADCT: quem pode parcelar. -/
def podeParcelar : Ente → Bool
  | .estado | .distritoFederal | .municipio => true   -- art. 115
  | .consorcioIntermunicipal => true                  -- art. 116-A

/-- TRADUÇÃO do art. 159, I, "b": o FPM é dos Municípios. Estados e DF recebem o FPE ("a"). -/
def recebeFPM : Ente → Bool
  | .municipio => true
  | _ => false

/-- TRADUÇÃO: só pode autorizar a vinculação do FPM o ente que tem cota no FPM. -/
def podeVincularFPM : Ente → Bool := recebeFPM

/-- Art. 117: formalizar exige poder parcelar e autorizar a vinculação do FPM. -/
def podeFormalizar (e : Ente) : Bool := podeParcelar e && podeVincularFPM e

/-- ÂNCORA: as palavras e as remissões do texto sustentam a tradução. -/
theorem adct117_ancora :
    ["estados", "distrito", "municípios"].all (· ∈ p_adct115) = true ∧
    "consórcios" ∈ p_adct116A ∧
    ["fundo", "participação", "municípios"].all (· ∈ p_adct117) = true ∧
    ["115", "116", "116-a"].all (· ∈ p_adct117) = true ∧
    ["estados", "distrito"].all (· ∈ p_cf159_I_a) = true ∧
    "municípios" ∈ p_cf159_I_b ∧ "estados" ∉ p_cf159_I_b ∧ "distrito" ∉ p_cf159_I_b ∧
    [i_adct115, i_adct116, i_adct116A].all (vigente ·) = true := by
  decide +kernel

/-- Só os Municípios conseguem formalizar o parcelamento. -/
theorem adct117_so_municipios (e : Ente) : podeFormalizar e = true ↔ e = .municipio := by
  cases e <;> decide

/-- Estados, DF e consórcios ganharam o direito de parcelar e não conseguem formalizá-lo:
    para eles o parcelamento autorizado pelos arts. 115 e 116-A é inalcançável. -/
theorem adct117_parcelamento_inalcancavel :
    [Ente.estado, .distritoFederal, .consorcioIntermunicipal].all
      (fun e => podeParcelar e && !podeFormalizar e) = true := by
  decide

/-! ## 4. CF, art. 135 (redação da EC 19/1998)

"Os servidores integrantes das carreiras disciplinadas nas Seções II e III deste Capítulo serão
remunerados na forma do art. 39, § 4º." O Capítulo é o IV do Título IV (Das Funções Essenciais à
Justiça). Em 1998, a Seção III era "Da Advocacia e da Defensoria Pública". A EC 80/2014 a renomeou
para "Da Advocacia" e criou a Seção IV, "Da Defensoria Pública", sem alterar o art. 135. -/

/-- Título da Seção `n` numa lista de títulos. -/
def tituloDa (secoes : List (Nat × List String)) (n : Nat) : List String :=
  (secoes.lookup n).getD []

/-- TRADUÇÃO: a remissão "Seções II e III" abrange as matérias nomeadas nos títulos dessas Seções. -/
def abrangidas (secoes : List (Nat × List String)) : List String :=
  tituloDa secoes 2 ++ tituloDa secoes 3

/-- ÂNCORA: o art. 135 fala mesmo em "seções ii e iii deste capítulo" e está vigente. -/
theorem art135_ancora :
    ["seções", "ii", "e", "iii", "capítulo"].all (· ∈ p_cf135) = true ∧ vigente i_cf135 = true := by
  decide +kernel

/-- Em 1998 a remissão alcançava a Defensoria Pública. -/
theorem art135_em_1998_alcancava_defensoria : "defensoria" ∈ abrangidas secoesFuncoesEssenciais1998 := by
  decide +kernel

/-- Hoje não alcança: a Defensoria está na Seção IV, fora da remissão. -/
theorem art135_hoje_exclui_defensoria :
    "defensoria" ∉ abrangidas secoesFuncoesEssenciais ∧
    tituloDa secoesFuncoesEssenciais 4 = ["da", "defensoria", "pública"] := by
  decide +kernel

/-- A mudança veio só da renumeração das Seções: o texto do art. 135 e o título da Seção II
    são os mesmos nas duas datas; mudou o título da Seção III. -/
theorem art135_mudou_so_a_secao_III :
    tituloDa secoesFuncoesEssenciais1998 2 = tituloDa secoesFuncoesEssenciais 2 ∧
    tituloDa secoesFuncoesEssenciais1998 3 ≠ tituloDa secoesFuncoesEssenciais 3 := by
  decide +kernel

end CF88.Graves
