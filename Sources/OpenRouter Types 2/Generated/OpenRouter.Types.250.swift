public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCodeExecutionResult: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.AnthropicCodeExecutionOutput]
        public var returnCode: Int64
        public var stderr: String
        public var stdout: String
        public let type: OpenRouter.AnthropicCodeExecutionResult.TypeValue

        public init(content: [OpenRouter.AnthropicCodeExecutionOutput], returnCode: Int64, stderr: String, stdout: String) {
            self.content = content
            self.returnCode = returnCode
            self.stderr = stderr
            self.stdout = stdout
            self.type = .codeExecutionResult
        }

        private init(content: [OpenRouter.AnthropicCodeExecutionOutput], returnCode: Int64, stderr: String, stdout: String, type: OpenRouter.AnthropicCodeExecutionResult.TypeValue) {
            self.content = content
            self.returnCode = returnCode
            self.stderr = stderr
            self.stdout = stdout
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicCodeExecutionResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCodeExecutionResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeExecutionResult = "code_execution_result"
    }
}
