import LeanVerify.Invariants
namespace LeanVerify
theorem togo_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : togo_sovereign_aiExecute st n c sig = none := by
  simp [togo_sovereign_aiExecute, hP]

theorem togo_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    togo_sovereign_aiExecute st n c false = none := by
  simp [togo_sovereign_aiExecute]

theorem togo_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : togo_sovereign_aiExecute st n c sig = none := by
  unfold togo_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
