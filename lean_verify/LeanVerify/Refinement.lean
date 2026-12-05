import LeanVerify.Correctness
namespace LeanVerify
def bch_insurance_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (bch_insurance_aiExecute bch_insurance_aiInitNode 101 5 true).isSome = true := by decide
example : bch_insurance_aiExecute bch_insurance_aiInitNode 101 5 false = none := by decide
example : bch_insurance_aiExecute { bch_insurance_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
