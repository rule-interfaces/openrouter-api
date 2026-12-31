public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopServerToolsWhenFinishReasonIs: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public let type: OpenRouter.StopServerToolsWhenFinishReasonIs.TypeValue

        public init(reason: String) {
            self.reason = reason
            self.type = .finishReasonIs
        }

        private init(reason: String, type: OpenRouter.StopServerToolsWhenFinishReasonIs.TypeValue) {
            self.reason = reason
            self.type = type
        }
    }
}

extension OpenRouter.StopServerToolsWhenFinishReasonIs.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.StopServerToolsWhenFinishReasonIs {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case finishReasonIs = "finish_reason_is"
    }
}
