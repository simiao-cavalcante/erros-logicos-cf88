/-
  Teoremas estruturais sobre o texto vigente da CF/88 e do ADCT.

  O QUE ISTO PROVA, E O QUE NÃO PROVA
  Os dados (CF88/Dados.lean) foram extraídos do HTML do Planalto por um parser em Python.
  O Lean não lê a Constituição: ele confere, pelo kernel, propriedades dos dados extraídos.
  Se o parser errou ao extrair, a prova vale para o dado errado. Os teoremas abaixo dizem,
  portanto, "o texto, tal como extraído, satisfaz P" — nada além disso.
-/
import CF88.Dados

namespace CF88
open Dados

/-- O dispositivo de índice `i` está vigente (bit `i` da máscara). -/
def vigente (i : Nat) : Bool := mascaraVigente.testBit i

/-! ## Contagens -/

/-- 3.383 dispositivos vigentes, como informa o relatório. -/
theorem total_vigentes :
    ((List.range totalDispositivos).filter vigente).length = esperadoVigentes := by
  decide +kernel

/-! ## Remissões internas -/

def apontaVigente (r : Remissao) : Bool :=
  match r.alvo with
  | some i => decide (i < totalDispositivos) && vigente i
  | none => false

def apontaRevogado (r : Remissao) : Bool :=
  match r.alvo with
  | some i => decide (i < totalDispositivos) && !vigente i
  | none => false

/-- As 1.014 remissões classificadas como válidas apontam, todas, para dispositivo existente e vigente. -/
theorem remissoes_validas :
    remissoesValidas.length = 1014 ∧ remissoesValidas.all apontaVigente = true := by
  decide +kernel

/-- As 5 remissões classificadas como "a revogado" apontam, todas, para dispositivo que existe e está revogado. -/
theorem remissoes_a_revogado :
    remissoesARevogado.length = 5 ∧ remissoesARevogado.all apontaRevogado = true := by
  decide +kernel

/-- As 6 remissões "a inexistente" citam rótulo que não está na árvore.
    Atenção: isto é verdade por construção (o parser gravou `none`); o teorema só registra o dado. -/
theorem remissoes_a_inexistente :
    remissoesAInexistente.length = 6 ∧ remissoesAInexistente.all (·.alvo.isNone) = true := by
  decide +kernel

/-- Art. 144-A, § 5º (EC 142/2026) remete aos "incisos I a VI" do caput do art. 144.
    Nessa faixa está o inciso III, revogado pela mesma emenda, e fora dela fica o inciso VII, vigente.
    A leitura "I a VI" → {I,…,VI} é transcrição manual; o Lean confere os rótulos e a vigência. -/
theorem art144A_par5_faixa :
    rotulos[i_cf144_III]? = some "CF:art144:incIII" ∧ vigente i_cf144_III = false ∧
    rotulos[i_cf144_VII]? = some "CF:art144:incVII" ∧ vigente i_cf144_VII = true ∧
    rotulos[i_cf144_I]? = some "CF:art144:incI" ∧ rotulos[i_cf144_VI]? = some "CF:art144:incVI" ∧
    i_cf144_I ≤ i_cf144_III ∧ i_cf144_III ≤ i_cf144_VI ∧ i_cf144_VI < i_cf144_VII := by
  decide +kernel

/-- ADCT, art. 107-A, § 6º remete ao art. 107 do ADCT, que está revogado. -/
theorem adct107A_par6_cita_revogado :
    rotulos[i_adct107A_par6]? = some "ADCT:art107-A:par6" ∧ vigente i_adct107A_par6 = true ∧
    rotulos[i_adct107]? = some "ADCT:art107:caput" ∧ vigente i_adct107 = false ∧
    remissoesARevogado.any (fun r => r.origem == i_adct107A_par6 && r.alvo == some i_adct107) = true := by
  decide +kernel

/-- ADCT, art. 121, parágrafo único (EC 126/2022) remete aos limites do art. 107 do ADCT, revogado. -/
theorem adct121_cita_revogado :
    rotulos[i_adct121_parunico]? = some "ADCT:art121:parunico" ∧ vigente i_adct121_parunico = true ∧
    remissoesARevogado.any (fun r => r.origem == i_adct121_parunico && r.alvo == some i_adct107) = true := by
  decide +kernel

/-! ## Numeração (LC 95/1998, art. 10)

Cada grupo de irmãos é uma lista de rótulos (base, sufixo): `(5, 0)` = 5, `(5, 1)` = 5-A.
Regra: começa em 1; o próximo é a base seguinte sem sufixo, ou a mesma base com o sufixo seguinte.
Nas alíneas aceita-se o salto de k, w e y (ortografia anterior a 2009). -/

def proximo (n : Nivel) : Rotulo → Rotulo → Bool
  | (b, s), (b', s') =>
    if s' == 0 then
      b' == b + 1 || (n == .alinea && b' == b + 2 && (b + 1 == 11 || b + 1 == 23 || b + 1 == 25))
    else b' == b && s' == s + 1

def emSequencia (n : Nivel) : List Rotulo → Bool
  | a :: b :: r => proximo n a b && emSequencia n (b :: r)
  | _ => true

def grupoOk : Nivel × List Rotulo → Bool
  | (n, l) => l.head? == some (1, 0) && emSequencia n l

/-- Todos os 614 grupos de artigos, parágrafos, incisos e alíneas seguem a numeração da LC 95/1998. -/
theorem numeracao_sem_saltos : grupos.length = 614 ∧ grupos.all grupoOk = true := by
  decide +kernel

/-! ## Numerais por extenso

Leitor de números escritos em português, implementado aqui, no Lean. -/

def valorPalavra : String → Option Nat
  | "um" | "uma" => some 1 | "dois" | "duas" => some 2 | "três" => some 3 | "quatro" => some 4
  | "cinco" => some 5 | "seis" => some 6 | "sete" => some 7 | "oito" => some 8 | "nove" => some 9
  | "dez" => some 10 | "onze" => some 11 | "doze" => some 12 | "treze" => some 13
  | "quatorze" | "catorze" => some 14 | "quinze" => some 15 | "dezesseis" => some 16
  | "dezessete" => some 17 | "dezoito" => some 18 | "dezenove" => some 19
  | "vinte" => some 20 | "trinta" => some 30 | "quarenta" => some 40
  | "cinquenta" | "cinqüenta" => some 50 | "sessenta" => some 60 | "setenta" => some 70
  | "oitenta" => some 80 | "noventa" => some 90 | "cem" | "cento" => some 100
  | "duzentos" | "duzentas" => some 200 | "trezentos" | "trezentas" => some 300
  | "quatrocentos" => some 400 | "quinhentos" => some 500 | "seiscentos" => some 600
  | "setecentos" => some 700 | "oitocentos" => some 800 | "novecentos" => some 900
  | _ => none

/-- Estado: (milhões já fechados, milhares já fechados, grupo corrente). -/
def passo (st : Option (Nat × Nat × Nat)) (w : String) : Option (Nat × Nat × Nat) := do
  let (m, t, c) ← st
  if w == "e" then return (m, t, c)
  if w == "mil" then return (m, t + (if c == 0 then 1 else c) * 1000, 0)
  if w == "milhão" || w == "milhões" then
    return (m + (if t + c == 0 then 1 else t + c) * 1000000, 0, 0)
  let v ← valorPalavra w
  return (m, t, c + v)

def valorExtenso (ws : List String) : Option Nat :=
  (ws.foldl passo (some (0, 0, 0))).map fun (m, t, c) => m + t + c

example : valorExtenso ["um", "milhão", "e", "trezentos", "e", "cinquenta", "mil"] = some 1350000 := by
  decide +kernel

/-- Os 186 pares "algarismos (extenso)" de números inteiros do texto vigente batem. -/
theorem numerais_conferem :
    numerais.length = 186 ∧ numerais.all (fun (n, ws) => valorExtenso ws == some n) = true := by
  decide +kernel

end CF88
