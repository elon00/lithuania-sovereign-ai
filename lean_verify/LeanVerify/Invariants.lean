import LeanVerify.Transitions
namespace LeanVerify
def lithuania_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= lithuania_sovereign_aiQuotaCap
end LeanVerify
