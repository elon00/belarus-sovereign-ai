import LeanVerify.Invariants
namespace LeanVerify
theorem belarus_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : belarus_sovereign_aiExecute st n c sig = none := by
  simp [belarus_sovereign_aiExecute, hP]

theorem belarus_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    belarus_sovereign_aiExecute st n c false = none := by
  simp [belarus_sovereign_aiExecute]

theorem belarus_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : belarus_sovereign_aiExecute st n c sig = none := by
  unfold belarus_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
