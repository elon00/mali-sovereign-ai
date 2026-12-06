import LeanVerify.Invariants
namespace LeanVerify
theorem mali_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mali_sovereign_aiExecute st n c sig = none := by
  simp [mali_sovereign_aiExecute, hP]

theorem mali_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mali_sovereign_aiExecute st n c false = none := by
  simp [mali_sovereign_aiExecute]

theorem mali_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mali_sovereign_aiExecute st n c sig = none := by
  unfold mali_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
