import LeanVerify.Invariants
namespace LeanVerify
theorem rust_pqc_replay_rejected (seen : List Nat) (now : Nat) (env : PqcEnvelope)
    (hTime : now <= env.expiresAt) (hSeen : seen.contains env.nonce = true) :
    verifyPqcEnvelope seen now env = PqcVerifyResult.replayDetected := by
  unfold verifyPqcEnvelope
  split
  · omega
  · simp [hSeen]

theorem rust_pqc_expired_rejected (seen : List Nat) (now : Nat) (env : PqcEnvelope)
    (hExp : now > env.expiresAt) :
    verifyPqcEnvelope seen now env = PqcVerifyResult.expired := by
  simp [verifyPqcEnvelope, hExp]
end LeanVerify
