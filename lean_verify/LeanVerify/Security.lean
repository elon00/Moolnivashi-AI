import LeanVerify.Invariants
namespace LeanVerify
theorem moolnivashi_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : moolnivashi_aiExecute st n c sig = none := by
  simp [moolnivashi_aiExecute, hP]

theorem moolnivashi_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    moolnivashi_aiExecute st n c false = none := by
  simp [moolnivashi_aiExecute]

theorem moolnivashi_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : moolnivashi_aiExecute st n c sig = none := by
  unfold moolnivashi_aiExecute
  rw [hSeen]
  simp
end LeanVerify
