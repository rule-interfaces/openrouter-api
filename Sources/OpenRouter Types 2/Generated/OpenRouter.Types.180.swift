public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipelineStage: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: OpenRouter.PipelineStage.TypeValue
        public var costUsd: Double?
        public var data: JSON?
        public var guardrailId: String?
        public var guardrailScope: String?
        public var summary: String?

        public init(
            name: String,
            type: OpenRouter.PipelineStage.TypeValue,
            costUsd: Double? = nil,
            data: JSON? = nil,
            guardrailId: String? = nil,
            guardrailScope: String? = nil,
            summary: String? = nil
        ) {
            self.name = name
            self.type = type
            self.costUsd = costUsd
            self.data = data
            self.guardrailId = guardrailId
            self.guardrailScope = guardrailScope
            self.summary = summary
        }
    }
}

extension OpenRouter.PipelineStage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "guardrail": .guardrail
            case "plugin": .plugin
            case "server_tools": .serverTools
            case "response_healing": .responseHealing
            case "context_compression": .contextCompression
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .guardrail: "guardrail"
        case .plugin: "plugin"
        case .serverTools: "server_tools"
        case .responseHealing: "response_healing"
        case .contextCompression: "context_compression"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PipelineStage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case guardrail
        case plugin
        case serverTools
        case responseHealing
        case contextCompression
        case other(String)
    }
}
