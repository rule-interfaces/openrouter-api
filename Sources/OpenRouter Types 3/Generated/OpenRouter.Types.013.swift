public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatFormatJsonSchemaConfig: Hashable, Sendable, JSON.Coded {
        public var jsonSchema: OpenRouter.ChatJsonSchemaConfig
        public let type: OpenRouter.ChatFormatJsonSchemaConfig.TypeValue

        public init(jsonSchema: OpenRouter.ChatJsonSchemaConfig) {
            self.jsonSchema = jsonSchema
            self.type = .jsonSchema
        }

        private init(jsonSchema: OpenRouter.ChatJsonSchemaConfig, type: OpenRouter.ChatFormatJsonSchemaConfig.TypeValue) {
            self.jsonSchema = jsonSchema
            self.type = type
        }
    }
}

extension OpenRouter.ChatFormatJsonSchemaConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFormatJsonSchemaConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
