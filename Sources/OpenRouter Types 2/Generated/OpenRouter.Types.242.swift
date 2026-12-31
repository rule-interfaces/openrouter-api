public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicBashCodeExecutionResult: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.AnthropicBashCodeExecutionOutput]
        public var returnCode: Int64
        public var stderr: String
        public var stdout: String
        public let type: OpenRouter.AnthropicBashCodeExecutionResult.TypeValue

        public init(content: [OpenRouter.AnthropicBashCodeExecutionOutput], returnCode: Int64, stderr: String, stdout: String) {
            self.content = content
            self.returnCode = returnCode
            self.stderr = stderr
            self.stdout = stdout
            self.type = .bashCodeExecutionResult
        }

        private init(content: [OpenRouter.AnthropicBashCodeExecutionOutput], returnCode: Int64, stderr: String, stdout: String, type: OpenRouter.AnthropicBashCodeExecutionResult.TypeValue) {
            self.content = content
            self.returnCode = returnCode
            self.stderr = stderr
            self.stdout = stdout
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicBashCodeExecutionResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicBashCodeExecutionResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bashCodeExecutionResult = "bash_code_execution_result"
    }
}
