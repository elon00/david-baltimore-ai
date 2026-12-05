import LeanVerify.Invariants
namespace LeanVerify
theorem david_baltimore_ai_curve_price_nonzero (supply : Nat) :
    david_baltimore_aiCurvePrice supply > 0 := by
  unfold david_baltimore_aiCurvePrice david_baltimore_aiInitialPrice
  omega

theorem david_baltimore_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : david_baltimore_aiDisburse st caller amt = none := by
  simp [david_baltimore_aiDisburse, hAuth]

theorem david_baltimore_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : david_baltimore_aiDisburse st caller amt = none := by
  unfold david_baltimore_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
