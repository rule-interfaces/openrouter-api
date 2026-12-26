public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicTextEditorCodeExecutionViewResult: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var fileType: OpenRouter.AnthropicTextEditorCodeExecutionViewResult.FileType
        public let type: OpenRouter.AnthropicTextEditorCodeExecutionViewResult.TypeValue
        public var numLines: Int64?
        public var startLine: Int64?
        public var totalLines: Int64?

        public init(content: String, fileType: OpenRouter.AnthropicTextEditorCodeExecutionViewResult.FileType, numLines: Int64? = nil, startLine: Int64? = nil, totalLines: Int64? = nil) {
            self.content = content
            self.fileType = fileType
            self.numLines = numLines
            self.startLine = startLine
            self.totalLines = totalLines
            self.type = .textEditorCodeExecutionViewResult
        }

        private init(
            content: String,
            fileType: OpenRouter.AnthropicTextEditorCodeExecutionViewResult.FileType,
            type: OpenRouter.AnthropicTextEditorCodeExecutionViewResult.TypeValue,
            numLines: Int64?,
            startLine: Int64?,
            totalLines: Int64?
        ) {
            self.content = content
            self.fileType = fileType
            self.type = type
            self.numLines = numLines
            self.startLine = startLine
            self.totalLines = totalLines
        }
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionViewResult.FileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "pdf": .pdf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .pdf: "pdf"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionViewResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionViewResult {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case pdf
        case other(String)
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionViewResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditorCodeExecutionViewResult = "text_editor_code_execution_view_result"
    }
}
