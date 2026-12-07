import LeanVerify.Correctness
namespace LeanVerify
def belarus_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (belarus_sovereign_aiExecute belarus_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : belarus_sovereign_aiExecute belarus_sovereign_aiInitNode 101 5 false = none := by decide
example : belarus_sovereign_aiExecute { belarus_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
