public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputVideoReference: Hashable, Sendable, JSON.Coded {
        public let execution: OpenRouter.InputVideoReference.Execution
        public let type: OpenRouter.InputVideoReference.TypeValue
        public var videoId: String
        public var promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?

        public init(videoId: String, promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint? = nil) {
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.execution = .client
            self.type = .inputVideoReference
        }

        private init(execution: OpenRouter.InputVideoReference.Execution, type: OpenRouter.InputVideoReference.TypeValue, videoId: String, promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?) {
            self.execution = execution
            self.type = type
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenRouter.InputVideoReference.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.InputVideoReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.InputVideoReference {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.InputVideoReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideoReference = "input_video_reference"
    }
}
