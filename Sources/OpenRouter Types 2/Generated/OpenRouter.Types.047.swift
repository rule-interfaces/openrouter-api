public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopServerToolsWhenStepCountIs: Hashable, Sendable, JSON.Coded {
        public var stepCount: Int64
        public let type: OpenRouter.StopServerToolsWhenStepCountIs.TypeValue

        public init(stepCount: Int64) {
            self.stepCount = stepCount
            self.type = .stepCountIs
        }

        private init(stepCount: Int64, type: OpenRouter.StopServerToolsWhenStepCountIs.TypeValue) {
            self.stepCount = stepCount
            self.type = type
        }
    }
}

extension OpenRouter.StopServerToolsWhenStepCountIs.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.StopServerToolsWhenStepCountIs {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stepCountIs = "step_count_is"
    }
}
