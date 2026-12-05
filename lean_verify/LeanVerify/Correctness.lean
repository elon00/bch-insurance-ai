import LeanVerify.Security
namespace LeanVerify
theorem bch_insurance_ai_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : bch_insurance_aiExecute st n c sig = some st') :
    bch_insurance_aiWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold bch_insurance_aiExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
