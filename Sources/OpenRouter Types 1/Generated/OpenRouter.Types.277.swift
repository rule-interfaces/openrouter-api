public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCodeExecutionOutput: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public let type: OpenRouter.AnthropicCodeExecutionOutput.TypeValue

        public init(fileId: String) {
            self.fileId = fileId
            self.type = .codeExecutionOutput
        }

        private init(fileId: String, type: OpenRouter.AnthropicCodeExecutionOutput.TypeValue) {
            self.fileId = fileId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicCodeExecutionOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCodeExecutionOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeExecutionOutput = "code_execution_output"
    }
}
