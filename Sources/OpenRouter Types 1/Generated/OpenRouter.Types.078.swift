public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ClockTool.TypeValue

        public init() {
            self.type = .clock
        }

        private init(type: OpenRouter.ClockTool.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ClockTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ClockTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clock
    }
}
