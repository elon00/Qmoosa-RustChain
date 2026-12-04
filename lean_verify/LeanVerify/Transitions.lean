import LeanVerify.State
namespace LeanVerify
def verifyPqcEnvelope (seenNonces : List Nat) (now : Nat) (env : PqcEnvelope) : PqcVerifyResult :=
  if now > env.expiresAt then PqcVerifyResult.expired
  else if seenNonces.contains env.nonce then PqcVerifyResult.replayDetected
  else if !env.digestValid then PqcVerifyResult.digestMismatch
  else if !env.sigValid then PqcVerifyResult.invalidSignature
  else PqcVerifyResult.ok

def settleRustX402 (st : RustX402State) (amt : Nat) : Option RustX402State :=
  if st.settled || amt = 0 then none
  else
    let fee := (amt * rustFeeBps) / 10000
    some { gross := amt, fee := fee, net := amt - fee, settled := true }
end LeanVerify
