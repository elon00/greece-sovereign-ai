import LeanVerify.Correctness
namespace LeanVerify
def greece_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (greece_sovereign_aiExecute greece_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : greece_sovereign_aiExecute greece_sovereign_aiInitNode 101 5 false = none := by decide
example : greece_sovereign_aiExecute { greece_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
