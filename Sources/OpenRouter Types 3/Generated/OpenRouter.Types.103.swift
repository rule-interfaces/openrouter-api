public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputText: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.InputText.TypeValue
        public var promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?

        public init(text: String, promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint? = nil) {
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputText
        }

        private init(text: String, type: OpenRouter.InputText.TypeValue, promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?) {
            self.text = text
            self.type = type
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenRouter.InputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.InputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
