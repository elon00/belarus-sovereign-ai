import LeanVerify.Transitions
namespace LeanVerify
def belarus_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= belarus_sovereign_aiQuotaCap
end LeanVerify
