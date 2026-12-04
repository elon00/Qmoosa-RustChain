import LeanVerify.Correctness
namespace LeanVerify
def testEnv : PqcEnvelope := { nonce := 42, expiresAt := 2000, digestValid := true, sigValid := true }
example : verifyPqcEnvelope [1, 2] 1000 testEnv = PqcVerifyResult.ok := by decide
example : verifyPqcEnvelope [42] 1000 testEnv = PqcVerifyResult.replayDetected := by decide
example : verifyPqcEnvelope [] 2500 testEnv = PqcVerifyResult.expired := by decide
end LeanVerify
