import LeanVerify.Invariants
namespace LeanVerify
theorem greece_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : greece_sovereign_aiExecute st n c sig = none := by
  simp [greece_sovereign_aiExecute, hP]

theorem greece_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    greece_sovereign_aiExecute st n c false = none := by
  simp [greece_sovereign_aiExecute]

theorem greece_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : greece_sovereign_aiExecute st n c sig = none := by
  unfold greece_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
