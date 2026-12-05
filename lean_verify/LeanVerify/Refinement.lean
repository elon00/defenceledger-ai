import LeanVerify.Correctness
namespace LeanVerify
def defenceledger_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (defenceledger_aiExecute defenceledger_aiInitNode 101 5 true).isSome = true := by decide
example : defenceledger_aiExecute defenceledger_aiInitNode 101 5 false = none := by decide
example : defenceledger_aiExecute { defenceledger_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
