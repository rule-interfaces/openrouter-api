public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyDataPolicy: Hashable, Sendable, JSON.Coded {
        public var freeModelTrainingDisabled: Bool
        public var paidModelTrainingDisabled: Bool
        public var zdrRequired: OpenRouter.KeyDataPolicyZdrRequired

        public init(freeModelTrainingDisabled: Bool, paidModelTrainingDisabled: Bool, zdrRequired: OpenRouter.KeyDataPolicyZdrRequired) {
            self.freeModelTrainingDisabled = freeModelTrainingDisabled
            self.paidModelTrainingDisabled = paidModelTrainingDisabled
            self.zdrRequired = zdrRequired
        }
    }
}
