public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormatJsonSchemaConfig: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var schema: JSON
        public let type: OpenRouter.FormatJsonSchemaConfig.TypeValue
        public var description: String?
        public var strict: Bool?

        public init(name: String, schema: JSON, description: String? = nil, strict: Bool? = nil) {
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
            self.type = .jsonSchema
        }

        private init(name: String, schema: JSON, type: OpenRouter.FormatJsonSchemaConfig.TypeValue, description: String?, strict: Bool?) {
            self.name = name
            self.schema = schema
            self.type = type
            self.description = description
            self.strict = strict
        }
    }
}

extension OpenRouter.FormatJsonSchemaConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FormatJsonSchemaConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
