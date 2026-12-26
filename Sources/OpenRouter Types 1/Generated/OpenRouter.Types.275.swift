public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicTextEditorCodeExecutionStrReplaceResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicTextEditorCodeExecutionStrReplaceResult.TypeValue
        public var lines: [String]?
        public var newLines: Int64?
        public var newStart: Int64?
        public var oldLines: Int64?
        public var oldStart: Int64?

        public init(lines: [String]? = nil, newLines: Int64? = nil, newStart: Int64? = nil, oldLines: Int64? = nil, oldStart: Int64? = nil) {
            self.lines = lines
            self.newLines = newLines
            self.newStart = newStart
            self.oldLines = oldLines
            self.oldStart = oldStart
            self.type = .textEditorCodeExecutionStrReplaceResult
        }

        private init(type: OpenRouter.AnthropicTextEditorCodeExecutionStrReplaceResult.TypeValue, lines: [String]?, newLines: Int64?, newStart: Int64?, oldLines: Int64?, oldStart: Int64?) {
            self.type = type
            self.lines = lines
            self.newLines = newLines
            self.newStart = newStart
            self.oldLines = oldLines
            self.oldStart = oldStart
        }
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionStrReplaceResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionStrReplaceResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditorCodeExecutionStrReplaceResult = "text_editor_code_execution_str_replace_result"
    }
}
