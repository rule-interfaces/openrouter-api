public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShellServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ShellServerTool.TypeValue

        public init() {
            self.type = .shell
        }

        private init(type: OpenRouter.ShellServerTool.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ShellServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ShellServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}
