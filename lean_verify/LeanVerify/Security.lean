import LeanVerify.Invariants
namespace LeanVerify
theorem lithuania_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : lithuania_sovereign_aiExecute st n c sig = none := by
  simp [lithuania_sovereign_aiExecute, hP]

theorem lithuania_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    lithuania_sovereign_aiExecute st n c false = none := by
  simp [lithuania_sovereign_aiExecute]

theorem lithuania_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : lithuania_sovereign_aiExecute st n c sig = none := by
  unfold lithuania_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
