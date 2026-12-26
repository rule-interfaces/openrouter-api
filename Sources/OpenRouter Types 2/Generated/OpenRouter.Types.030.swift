public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadTool: Hashable, Sendable, JSON.Coded {
        public let execution: OpenRouter.VideoReadTool.Execution
        public let type: OpenRouter.VideoReadTool.TypeValue

        public init() {
            self.execution = .client
            self.type = .videoRead
        }

        private init(execution: OpenRouter.VideoReadTool.Execution, type: OpenRouter.VideoReadTool.TypeValue) {
            self.execution = execution
            self.type = type
        }
    }
}

extension OpenRouter.VideoReadTool.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.VideoReadTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.VideoReadTool {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.VideoReadTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoRead = "video_read"
    }
}
