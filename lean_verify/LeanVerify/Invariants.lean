import LeanVerify.Transitions
namespace LeanVerify
def david_baltimore_aiCurvePrice (supply : Nat) : Nat :=
  david_baltimore_aiInitialPrice + david_baltimore_aiSlope * supply
end LeanVerify
