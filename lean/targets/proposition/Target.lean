import Mathlib

/-- Configurations of k tokens, with an edge for one move to an unoccupied vertex. -/
def ReyesDalfoFiolLayerMaxima.tokenGraph {V : Type*} [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : SimpleGraph (Set.powersetCard V k) where
  Adj s t := ∃ u v, s.val \ t.val = {u} ∧ t.val \ s.val = {v} ∧ G.Adj u v
  symm := ⟨by
    rintro s t ⟨u, v, hu, hv, h⟩
    exact ⟨v, u, hv, hu, h.symm⟩⟩
  loopless := ⟨by
    rintro s ⟨u, v, hu, hv, h⟩
    simp at hu⟩

instance ReyesDalfoFiolLayerMaxima.instTokenGraphDecidableAdj {V : Type*} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (k : ℕ) :
    DecidableRel (ReyesDalfoFiolLayerMaxima.tokenGraph G k).Adj := by
  unfold ReyesDalfoFiolLayerMaxima.tokenGraph
  infer_instance

open ReyesDalfoFiolLayerMaxima (tokenGraph)

/-- The eigenvalues of the ordinary real Laplacian, counted with multiplicity. -/
noncomputable def ReyesDalfoFiolLayerMaxima.spectrum {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Multiset ℝ :=
  Multiset.map (G.isHermitian_lapMatrix ℝ).eigenvalues Finset.univ.val

open ReyesDalfoFiolLayerMaxima (spectrum)

/-- The multiset of eigenvalues remaining after subtraction of the previous spectrum. -/
noncomputable def ReyesDalfoFiolLayerMaxima.layer {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (k : ℕ) : Multiset ℝ := by
  classical
  exact spectrum (tokenGraph G k) - spectrum (tokenGraph G (k - 1))

open ReyesDalfoFiolLayerMaxima (layer)

private theorem reyesDalfoFiolSpectrumCard {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] :
    (spectrum G).card = Fintype.card V := by
  simp [ReyesDalfoFiolLayerMaxima.spectrum]

private theorem reyesDalfoFiolLayerNonempty {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (k : ℕ) (hk : 1 ≤ k) (hkn : k ≤ n / 2) :
    (layer G k).toFinset.Nonempty := by
  classical
  apply Multiset.toFinset_nonempty.mpr
  intro hz
  have hs : spectrum (tokenGraph G k) ≤ spectrum (tokenGraph G (k - 1)) :=
    tsub_eq_zero_iff_le.mp hz
  have hc := Multiset.card_le_card hs
  simp only [reyesDalfoFiolSpectrumCard] at hc
  have card_tokens (j : ℕ) : Fintype.card (Set.powersetCard (Fin n) j) = n.choose j := by
    simpa only [Nat.card_eq_fintype_card, Fintype.card_fin] using
      (Set.powersetCard.card (α := Fin n) (n := j))
  rw [card_tokens, card_tokens] at hc
  have he := Nat.choose_succ_right_eq n (k - 1)
  have hk1 : k - 1 + 1 = k := by omega
  rw [hk1] at he
  have hp : 0 < n.choose (k - 1) := Nat.choose_pos (by omega)
  have hlt : k < n - (k - 1) := by omega
  have hm := Nat.mul_lt_mul_of_pos_left hlt hp
  rw [← he] at hm
  have hn : n.choose (k - 1) < n.choose k := (Nat.mul_lt_mul_right (by omega)).mp hm
  omega

/-- The k-spectral radius from Definition 3.1 on its admissible domain. -/
noncomputable def ReyesDalfoFiolLayerMaxima.rho {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (k : ℕ) (hk : 1 ≤ k) (hkn : k ≤ n / 2) : ℝ := by
  classical
  exact (layer G k).toFinset.max' (reyesDalfoFiolLayerNonempty G k hk hkn)

open ReyesDalfoFiolLayerMaxima (rho)

/-- Conjecture 3.3, expressed as the comparison of every pair of successive maxima. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    ∀ (k : ℕ) (hk : 1 ≤ k) (hkn : k < n / 2),
      rho G k hk (Nat.le_of_lt hkn) ≤
        rho G (k + 1) (by omega) (by omega)
