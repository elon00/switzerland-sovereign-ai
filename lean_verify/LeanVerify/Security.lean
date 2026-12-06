import LeanVerify.Invariants
namespace LeanVerify
theorem switzerland_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : switzerland_sovereign_aiExecute st n c sig = none := by
  simp [switzerland_sovereign_aiExecute, hP]

theorem switzerland_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    switzerland_sovereign_aiExecute st n c false = none := by
  simp [switzerland_sovereign_aiExecute]

theorem switzerland_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : switzerland_sovereign_aiExecute st n c sig = none := by
  unfold switzerland_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
