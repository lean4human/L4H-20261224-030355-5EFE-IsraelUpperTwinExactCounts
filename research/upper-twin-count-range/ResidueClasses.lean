import Mathlib.Data.List.Nodup
import Mathlib.Data.Nat.Prime.Basic
import Target

namespace Israel.UpperTwin

def IsUpper (p : ℕ) : Prop := p.Prime ∧ (p - 2).Prime

instance (p : ℕ) : Decidable (IsUpper p) := by
  unfold IsUpper
  infer_instance

private theorem prime_nonzero_remainder {p d : ℕ} (hp : p.Prime)
    (hd : 2 ≤ d) (hlt : d < p) : p % d ≠ 0 := by
  intro hz
  exact (Nat.ne_of_lt hlt) ((Nat.dvd_prime_two_le hp hd).mp (Nat.dvd_of_mod_eq_zero hz))

theorem lower_bound {p : ℕ} (hp : IsUpper p) : 5 ≤ p := by
  have h : 2 ≤ p - 2 := hp.2.two_le
  by_contra! hn
  have he : p = 4 := by omega
  subst p
  have hnp : ¬ Nat.Prime 4 := by decide
  exact hnp hp.1

private theorem upper_residue {p : ℕ} (hp : IsUpper p) (hne : p ≠ 5) : p % 6 = 1 := by
  have hlo := lower_bound hp
  have hparity := hp.1.eq_two_or_odd.resolve_left (by omega)
  have h3 := prime_nonzero_remainder hp.1 (d := 3) (by decide) (by omega)
  have h3' := prime_nonzero_remainder hp.2 (d := 3) (by decide) (by omega)
  have h3two : p % 3 ≠ 2 := by
    intro htwo
    apply h3'
    omega
  have hsmall : p % 6 < 6 := Nat.mod_lt p (by decide)
  have hm2 : p % 6 % 2 = 1 := by
    rw [Nat.mod_mod_of_dvd _ (show 2 ∣ 6 by decide), hparity]
  have hm3 : p % 6 % 3 = 1 := by
    rw [Nat.mod_mod_of_dvd _ (show 3 ∣ 6 by decide)]
    omega
  omega

private theorem mem_starts {m p : ℕ} :
    p ∈ israelTwinStarts m ↔ p < m ∧ p < m - p ∧ IsUpper p ∧ IsUpper (m - p) := by
  simp only [israelTwinStarts, List.mem_filter, List.mem_range, decide_eq_true_eq, IsUpper]
  tauto

theorem residue_of_start {m p : ℕ} (h : p ∈ israelTwinStarts m) :
    (p = 5 ∧ m % 6 = 0) ∨ (p ≠ 5 ∧ m % 6 = 2) := by
  obtain ⟨hpm, hpq, hp, hq⟩ := mem_starts.mp h
  have hlo := lower_bound hp
  have hqmod := upper_residue hq (by omega)
  by_cases h5 : p = 5
  · exact Or.inl ⟨h5, by omega⟩
  · have hpmod := upper_residue hp h5
    exact Or.inr ⟨h5, by omega⟩

theorem starts_of_non_two_residue {m : ℕ} (h : m % 6 ≠ 2) :
    israelTwinStarts m =
      (if 10 < m ∧ IsUpper (m - 5) then [5] else []) := by
  have only_five (p : ℕ) (hp : p ∈ israelTwinStarts m) : p = 5 := by
    rcases residue_of_start hp with hzero | htwo
    · exact hzero.1
    · exact (h htwo.2).elim
  by_cases hm : 10 < m ∧ IsUpper (m - 5)
  · simp [hm]
    have hasFive : 5 ∈ israelTwinStarts m :=
      mem_starts.mpr ⟨by omega, by omega, ⟨by decide, by decide⟩, hm.2⟩
    have distinct : (israelTwinStarts m).Nodup := by
      unfold israelTwinStarts
      exact List.Nodup.filter _ List.nodup_range
    cases starts : israelTwinStarts m with
    | nil =>
      rw [starts] at hasFive
      exact (List.not_mem_nil hasFive).elim
    | cons p rest =>
      have hp : p ∈ israelTwinStarts m := by rw [starts]; simp
      have he := only_five p hp
      subst p
      have hnodup := List.nodup_cons.mp (starts ▸ distinct)
      have empty : rest = [] := by
        refine List.eq_nil_iff_forall_not_mem.mpr fun x hx => ?_
        have hx' : x ∈ israelTwinStarts m := by rw [starts]; exact List.mem_cons_of_mem _ hx
        have hx5 := only_five x hx'
        exact hnodup.1 (hx5 ▸ hx)
      simp [empty]
  · simp [hm]
    refine List.eq_nil_iff_forall_not_mem.mpr fun p hp => ?_
    have he := only_five p hp
    subst p
    obtain ⟨_, h5m, _, hupper⟩ := mem_starts.mp hp
    exact hm ⟨by omega, hupper⟩

theorem ways_of_non_two_residue {m : ℕ} (h : m % 6 ≠ 2) :
    israelWays m = (if 10 < m ∧ IsUpper (m - 5) then 1 else 0) := by
  rw [israelWays, starts_of_non_two_residue h]
  split <;> rfl

theorem residue_of_multiple_representations {m : ℕ} (h : 2 ≤ israelWays m) :
    m % 6 = 2 := by
  by_contra! hn
  rw [ways_of_non_two_residue hn] at h
  split at h <;> omega

end Israel.UpperTwin
