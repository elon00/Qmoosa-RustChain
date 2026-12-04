import LeanVerify.Types
namespace LeanVerify
structure PqcEnvelope where
  nonce : Nat
  expiresAt : Nat
  digestValid : Bool
  sigValid : Bool
  deriving Repr, DecidableEq

structure RustX402State where
  gross : Nat
  fee : Nat
  net : Nat
  settled : Bool
  deriving Repr, DecidableEq
end LeanVerify
