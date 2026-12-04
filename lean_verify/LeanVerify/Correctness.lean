import LeanVerify.Security
namespace LeanVerify
theorem rust_pqc_soundness (seen : List Nat) (now : Nat) (env : PqcEnvelope) :
    envelopeAcceptedOnlyIfValid (verifyPqcEnvelope seen now env) seen now env := by
  unfold envelopeAcceptedOnlyIfValid verifyPqcEnvelope
  intro hOk
  repeat (split at hOk; try contradiction)
  rename_i h1 h2 h3 h4
  have hd : env.digestValid = true := by cases h : env.digestValid <;> simp_all
  have hs : env.sigValid = true := by cases h : env.sigValid <;> simp_all
  have hNotSeen : !(seen.contains env.nonce) = true := by cases h : seen.contains env.nonce <;> simp_all
  exact ⟨by omega, hNotSeen, hd, hs⟩

theorem rust_x402_conserves_amount (st st' : RustX402State) (amt : Nat)
    (hSet : settleRustX402 st amt = some st') :
    st'.fee + st'.net = st'.gross := by
  unfold settleRustX402 at hSet
  split at hSet
  · contradiction
  · injection hSet with hEq
    subst hEq
    dsimp only
    unfold rustFeeBps
    omega
end LeanVerify
