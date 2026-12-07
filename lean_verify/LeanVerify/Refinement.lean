import LeanVerify.Correctness
namespace LeanVerify
def togo_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (togo_sovereign_aiExecute togo_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : togo_sovereign_aiExecute togo_sovereign_aiInitNode 101 5 false = none := by decide
example : togo_sovereign_aiExecute { togo_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
