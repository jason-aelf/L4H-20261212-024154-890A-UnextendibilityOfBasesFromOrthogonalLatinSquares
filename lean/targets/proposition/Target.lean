import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d mu : ℕ), 2 ≤ d →
    let Point := Fin d × Fin d
    let BasisIndex := Fin 2 ⊕ Fin mu
    let inner : (Point → ℂ) → (Point → ℂ) → ℂ := fun u v =>
      Finset.univ.sum (fun p : Point => star (u p) * v p)
    ∀ (squares : Fin mu → Point → Fin d) (hadamard : Fin d → Fin d → ℂ),
      (∀ (a : Fin mu) (x : Fin d),
        Function.Bijective (fun y : Fin d => squares a (x, y))) →
      (∀ (a : Fin mu) (y : Fin d),
        Function.Bijective (fun x : Fin d => squares a (x, y))) →
      (∀ (a b : Fin mu), a ≠ b →
        Function.Bijective (fun p : Point => (squares a p, squares b p))) →
      (∀ j k : Fin d, Complex.normSq (hadamard j k) = (1 : ℝ) / (d : ℝ)) →
      (∀ j j₂ : Fin d,
        Finset.univ.sum (fun k : Fin d => star (hadamard j k) * hadamard j₂ k) =
          (if j = j₂ then (1 : ℂ) else 0)) →
      let label : BasisIndex → Point → Fin d := fun a p =>
        match a with
        | Sum.inl side => if side = (0 : Fin 2) then p.1 else p.2
        | Sum.inr square => squares square p
      let position : BasisIndex → Point → Fin d := fun a p =>
        match a with
        | Sum.inl side => if side = (0 : Fin 2) then p.2 else p.1
        | Sum.inr _ => p.1
      let constructed : BasisIndex → Point → Point → ℂ := fun a s p =>
        if label a p = s.1 then hadamard s.2 (position a p) else 0
      ¬ ∃ extra : Point → Point → ℂ,
        (∀ s t : Point,
          inner (extra s) (extra t) = (if s = t then (1 : ℂ) else 0)) ∧
        (∀ (a : BasisIndex) (s t : Point),
          Complex.normSq (inner (constructed a s) (extra t)) =
            (1 : ℝ) / ((d : ℝ) ^ 2))
