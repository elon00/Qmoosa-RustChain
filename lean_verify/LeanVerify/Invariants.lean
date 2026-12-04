import LeanVerify.Transitions
namespace LeanVerify
def envelopeAcceptedOnlyIfValid (res : PqcVerifyResult) (seen : List Nat) (now : Nat) (env : PqcEnvelope) : Prop :=
  res = PqcVerifyResult.ok -> (now <= env.expiresAt ∧ !(seen.contains env.nonce) ∧ env.digestValid = true ∧ env.sigValid = true)
end LeanVerify
