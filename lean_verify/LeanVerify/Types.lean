namespace LeanVerify
inductive PqcVerifyResult where
  | ok | expired | replayDetected | digestMismatch | invalidSignature
  deriving Repr, DecidableEq

def rustFeeBps : Nat := 100
end LeanVerify
