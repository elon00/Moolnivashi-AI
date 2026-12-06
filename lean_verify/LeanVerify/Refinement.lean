import LeanVerify.Correctness
namespace LeanVerify
def moolnivashi_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (moolnivashi_aiExecute moolnivashi_aiInitNode 101 5 true).isSome = true := by decide
example : moolnivashi_aiExecute moolnivashi_aiInitNode 101 5 false = none := by decide
example : moolnivashi_aiExecute { moolnivashi_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
