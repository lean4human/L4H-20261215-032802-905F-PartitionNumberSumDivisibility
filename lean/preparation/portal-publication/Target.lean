import Mathlib

/-- The number of unordered partitions into positive integer parts. -/
noncomputable def sunPartitionNumber (k : ℕ) : ℕ :=
  Fintype.card (Nat.Partition k)

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 0 < m → ∃ n : ℕ, 0 < n ∧
    (m + n) ∣ (sunPartitionNumber m + sunPartitionNumber n)
