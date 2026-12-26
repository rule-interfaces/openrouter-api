public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodexLocalShellTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.CodexLocalShellTool.TypeValue

        public init() {
            self.type = .localShell
        }

        private init(type: OpenRouter.CodexLocalShellTool.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.CodexLocalShellTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodexLocalShellTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case localShell = "local_shell"
    }
}
