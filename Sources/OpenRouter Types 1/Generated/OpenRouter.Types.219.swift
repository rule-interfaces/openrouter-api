public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterLogsOutput: Hashable, Sendable, JSON.Coded {
        public var logs: String
        public let type: OpenRouter.CodeInterpreterLogsOutput.TypeValue

        public init(logs: String) {
            self.logs = logs
            self.type = .logs
        }

        private init(logs: String, type: OpenRouter.CodeInterpreterLogsOutput.TypeValue) {
            self.logs = logs
            self.type = type
        }
    }
}

extension OpenRouter.CodeInterpreterLogsOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterLogsOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
