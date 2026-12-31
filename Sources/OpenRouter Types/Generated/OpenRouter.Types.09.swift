public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatResult: Hashable, Sendable, JSON.Coded {
        public var choices: [OpenRouter.ChatChoice]
        public var created: Int64
        public var id: String
        public var model: String
        public let object: OpenRouter.ChatResult.Object
        public var alignment: OpenRouter.Alignment?
        public var openrouterMetadata: OpenRouter.OpenRouterMetadata?
        public var safeguardResults: [OpenRouter.ChatResult.SafeguardResults]?
        public var serviceTier: String?
        public var systemFingerprint: String?
        public var usage: OpenRouter.ChatUsage?

        public init(
            choices: [OpenRouter.ChatChoice],
            created: Int64,
            id: String,
            model: String,
            alignment: OpenRouter.Alignment? = nil,
            openrouterMetadata: OpenRouter.OpenRouterMetadata? = nil,
            safeguardResults: [OpenRouter.ChatResult.SafeguardResults]? = nil,
            serviceTier: String? = nil,
            systemFingerprint: String? = nil,
            usage: OpenRouter.ChatUsage? = nil
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.alignment = alignment
            self.openrouterMetadata = openrouterMetadata
            self.safeguardResults = safeguardResults
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.object = .chatCompletion
        }

        private init(
            choices: [OpenRouter.ChatChoice],
            created: Int64,
            id: String,
            model: String,
            object: OpenRouter.ChatResult.Object,
            alignment: OpenRouter.Alignment?,
            openrouterMetadata: OpenRouter.OpenRouterMetadata?,
            safeguardResults: [OpenRouter.ChatResult.SafeguardResults]?,
            serviceTier: String?,
            systemFingerprint: String?,
            usage: OpenRouter.ChatUsage?
        ) {
            self.choices = choices
            self.created = created
            self.id = id
            self.model = model
            self.object = object
            self.alignment = alignment
            self.openrouterMetadata = openrouterMetadata
            self.safeguardResults = safeguardResults
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
        }
    }
}

extension OpenRouter.ChatResult.Object {
    public var description: String { rawValue }
}

extension OpenRouter.ChatResult.SafeguardResults {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("dangerous_tool_use") { return .armorSafeguardResult(try OpenRouter.ArmorSafeguardResult.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type", "status"]) { return .anthropicSafeguardResult(try OpenRouter.AnthropicSafeguardResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicSafeguardResult(let value): try OpenRouter.AnthropicSafeguardResult.coder.json(value)
                case .armorSafeguardResult(let value): try OpenRouter.ArmorSafeguardResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ChatResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletion = "chat.completion"
    }
}

extension OpenRouter.ChatResult {
    public enum SafeguardResults: Hashable, Sendable, JSON.Coded {
        indirect case anthropicSafeguardResult(OpenRouter.AnthropicSafeguardResult)
        indirect case armorSafeguardResult(OpenRouter.ArmorSafeguardResult)
        case other(JSON)
    }
}
