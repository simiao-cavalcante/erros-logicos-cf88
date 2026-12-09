/-
  Faixas numéricas da CF/88 transcritas À MÃO para proposições do Lean.

  Aqui, ao contrário de Estrutura.lean, há semântica: cada dispositivo vira um predicado sobre
  um número. A tradução é minha e é o ponto frágil: quem discordar da leitura de "entre A e B"
  ou de "acima de" deve contestar a definição, não a prova. Uma vez aceita a tradução, as
  conclusões (sobreposição, lacuna, cobertura) são verificadas pelo kernel.
-/

namespace CF88.Faixas

/-! ## Art. 14, § 8º: militar alistável -/

/-- I: "se contar menos de dez anos de serviço". -/
def art14_8_I (anos : Nat) : Prop := anos < 10
/-- II: "se contar mais de dez anos de serviço". -/
def art14_8_II (anos : Nat) : Prop := anos > 10

/-- Exatamente dez anos de serviço é o único caso sem regra. -/
theorem art14_8_lacuna (anos : Nat) :
    ¬ art14_8_I anos ∧ ¬ art14_8_II anos ↔ anos = 10 := by
  unfold art14_8_I art14_8_II; omega

/-! ## Art. 29-A: limite de despesa do Legislativo municipal

"entre A e B" é lido com os dois extremos incluídos. É a leitura que o próprio texto sugere:
o inciso III começa em 300.001, logo o inciso II inclui 300.000. -/

def art29A_I   (p : Nat) : Prop := p ≤ 100000
def art29A_II  (p : Nat) : Prop := 100000 ≤ p ∧ p ≤ 300000
def art29A_III (p : Nat) : Prop := 300001 ≤ p ∧ p ≤ 500000
def art29A_IV  (p : Nat) : Prop := 500001 ≤ p ∧ p ≤ 3000000
def art29A_V   (p : Nat) : Prop := 3000001 ≤ p ∧ p ≤ 8000000
/-- VI: "acima de 8.000.001". -/
def art29A_VI  (p : Nat) : Prop := p > 8000001

def art29A_algum (p : Nat) : Prop :=
  art29A_I p ∨ art29A_II p ∨ art29A_III p ∨ art29A_IV p ∨ art29A_V p ∨ art29A_VI p

/-- 100.000 habitantes cabe nos incisos I (7%) e II (6%). -/
theorem art29A_sobreposicao : art29A_I 100000 ∧ art29A_II 100000 := by
  unfold art29A_I art29A_II; omega

/-- 8.000.001 habitantes não cabe em inciso nenhum. -/
theorem art29A_lacuna : ¬ art29A_algum 8000001 := by
  unfold art29A_algum art29A_I art29A_II art29A_III art29A_IV art29A_V art29A_VI; omega

/-- E é a única população sem faixa. -/
theorem art29A_resto_coberto (p : Nat) (h : p ≠ 8000001) : art29A_algum p := by
  unfold art29A_algum art29A_I art29A_II art29A_III art29A_IV art29A_V art29A_VI; omega

/-! ## Art. 29, IV: número máximo de Vereadores (EC 58/2009) -/

/-- "de mais de `a` e de até `b` habitantes". -/
def entre (a b p : Nat) : Prop := a < p ∧ p ≤ b

/-- Alínea "n": "de mais de 1.200.000 … e de até 1.350.000 habitantes" (35 Vereadores). -/
def art29_IV_n (p : Nat) : Prop := entre 1200000 1350000 p
/-- Alínea "o": "de 1.350.000 … e de até 1.500.000 habitantes" (37 Vereadores). Falta o "mais de". -/
def art29_IV_o (p : Nat) : Prop := 1350000 ≤ p ∧ p ≤ 1500000

/-- Município com 1.350.000 habitantes cabe nas alíneas "n" (35) e "o" (37). -/
theorem art29_IV_sobreposicao : art29_IV_n 1350000 ∧ art29_IV_o 1350000 := by
  unfold art29_IV_n art29_IV_o entre; omega

/-- E é o único ponto em comum entre as duas. -/
theorem art29_IV_unico_ponto (p : Nat) : art29_IV_n p ∧ art29_IV_o p ↔ p = 1350000 := by
  unfold art29_IV_n art29_IV_o entre; omega

/-- As 24 alíneas, de "a" a "x", cobrem todas as populações. -/
theorem art29_IV_cobre (p : Nat) :
    p ≤ 15000 ∨ entre 15000 30000 p ∨ entre 30000 50000 p ∨ entre 50000 80000 p ∨
    entre 80000 120000 p ∨ entre 120000 160000 p ∨ entre 160000 300000 p ∨
    entre 300000 450000 p ∨ entre 450000 600000 p ∨ entre 600000 750000 p ∨
    entre 750000 900000 p ∨ entre 900000 1050000 p ∨ entre 1050000 1200000 p ∨
    art29_IV_n p ∨ art29_IV_o p ∨ entre 1500000 1800000 p ∨ entre 1800000 2400000 p ∨
    entre 2400000 3000000 p ∨ entre 3000000 4000000 p ∨ entre 4000000 5000000 p ∨
    entre 5000000 6000000 p ∨ entre 6000000 7000000 p ∨ entre 7000000 8000000 p ∨
    p > 8000000 := by
  unfold art29_IV_n art29_IV_o entre; omega

end CF88.Faixas
