import LeanVerify.Invariants
namespace LeanVerify
theorem defenceledger_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : defenceledger_aiExecute st n c sig = none := by
  simp [defenceledger_aiExecute, hP]

theorem defenceledger_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    defenceledger_aiExecute st n c false = none := by
  simp [defenceledger_aiExecute]

theorem defenceledger_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : defenceledger_aiExecute st n c sig = none := by
  unfold defenceledger_aiExecute
  rw [hSeen]
  simp
end LeanVerify
