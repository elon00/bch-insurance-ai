-- Grounded in bch-insurance-ai (src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, src/bch_actuary_agent.py)
namespace LeanVerify
def bch_insurance_aiQuotaCap : Nat := 10000
def bch_insurance_aiEpochUnit : Nat := 100000
inductive BchInsuranceAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
