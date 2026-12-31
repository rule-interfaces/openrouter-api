public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicEncryptedCodeExecutionResult: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.AnthropicCodeExecutionOutput]
        public var encryptedStdout: String
        public var returnCode: Int64
        public var stderr: String
        public let type: OpenRouter.AnthropicEncryptedCodeExecutionResult.TypeValue

        public init(content: [OpenRouter.AnthropicCodeExecutionOutput], encryptedStdout: String, returnCode: Int64, stderr: String) {
            self.content = content
            self.encryptedStdout = encryptedStdout
            self.returnCode = returnCode
            self.stderr = stderr
            self.type = .encryptedCodeExecutionResult
        }

        private init(content: [OpenRouter.AnthropicCodeExecutionOutput], encryptedStdout: String, returnCode: Int64, stderr: String, type: OpenRouter.AnthropicEncryptedCodeExecutionResult.TypeValue) {
            self.content = content
            self.encryptedStdout = encryptedStdout
            self.returnCode = returnCode
            self.stderr = stderr
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicEncryptedCodeExecutionResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicEncryptedCodeExecutionResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedCodeExecutionResult = "encrypted_code_execution_result"
    }
}
