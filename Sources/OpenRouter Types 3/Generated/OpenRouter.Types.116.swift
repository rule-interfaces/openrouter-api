public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContentText: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.ChatContentText.TypeValue
        public var cacheControl: OpenRouter.ChatContentCacheControl?
        public var promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?

        public init(text: String, cacheControl: OpenRouter.ChatContentCacheControl? = nil, promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint? = nil) {
            self.text = text
            self.cacheControl = cacheControl
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .text
        }

        private init(text: String, type: OpenRouter.ChatContentText.TypeValue, cacheControl: OpenRouter.ChatContentCacheControl?, promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?) {
            self.text = text
            self.type = type
            self.cacheControl = cacheControl
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenRouter.ChatContentText.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatContentText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
