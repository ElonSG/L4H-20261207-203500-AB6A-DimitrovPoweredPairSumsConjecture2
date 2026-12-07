import Mathlib

def wishpool_target_prop : Prop := (
∀ n : ℕ, 2 ≤ n → ∀ k : ℕ, 1 ≤ k →
  let psi : ℕ := n / n.primeFactors.prod (fun p => p) * n.primeFactors.prod (fun p => p + 1)
  let x : ℝ := (Nat.totient n : ℝ) + (psi : ℝ)
  let y : ℝ := (Nat.totient n : ℝ) + (ArithmeticFunction.sigma 1 n : ℝ)
  let z : ℝ := (psi : ℝ) + (ArithmeticFunction.sigma 1 n : ℝ)
  (x ^ k + y ^ k + z ^ k) * (1 / x ^ k + 1 / y ^ k + 1 / z ^ k) ≥
    (5 * (n : ℝ) ^ k * ((n : ℝ) + 1) ^ k +
      2 * ((n : ℝ) + 1) ^ (2 * k) + 2 * (n : ℝ) ^ (2 * k)) /
    ((n : ℝ) ^ k * ((n : ℝ) + 1) ^ k)
)
