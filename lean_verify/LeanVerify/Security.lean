import LeanVerify.Invariants
namespace LeanVerify
theorem bch_insurance_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : bch_insurance_aiExecute st n c sig = none := by
  simp [bch_insurance_aiExecute, hP]

theorem bch_insurance_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    bch_insurance_aiExecute st n c false = none := by
  simp [bch_insurance_aiExecute]

theorem bch_insurance_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : bch_insurance_aiExecute st n c sig = none := by
  unfold bch_insurance_aiExecute
  rw [hSeen]
  simp
end LeanVerify
