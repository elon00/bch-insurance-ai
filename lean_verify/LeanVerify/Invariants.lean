import LeanVerify.Transitions
namespace LeanVerify
def bch_insurance_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bch_insurance_aiQuotaCap
end LeanVerify
