public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicBashCodeExecutionOutput: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public let type: OpenRouter.AnthropicBashCodeExecutionOutput.TypeValue

        public init(fileId: String) {
            self.fileId = fileId
            self.type = .bashCodeExecutionOutput
        }

        private init(fileId: String, type: OpenRouter.AnthropicBashCodeExecutionOutput.TypeValue) {
            self.fileId = fileId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicBashCodeExecutionOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicBashCodeExecutionOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bashCodeExecutionOutput = "bash_code_execution_output"
    }
}
