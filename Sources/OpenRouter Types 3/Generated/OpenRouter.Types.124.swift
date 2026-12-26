public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesContentBlockDeltaEvent: Hashable, Sendable, JSON.Coded {
        public var delta: OpenRouter.MessagesContentBlockDeltaEvent.Delta
        public var index: Int64
        public let type: OpenRouter.MessagesContentBlockDeltaEvent.TypeValue

        public init(delta: OpenRouter.MessagesContentBlockDeltaEvent.Delta, index: Int64) {
            self.delta = delta
            self.index = index
            self.type = .contentBlockDelta
        }

        private init(delta: OpenRouter.MessagesContentBlockDeltaEvent.Delta, index: Int64, type: OpenRouter.MessagesContentBlockDeltaEvent.TypeValue) {
            self.delta = delta
            self.index = index
            self.type = type
        }
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.TextDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.TextDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textDelta = "text_delta"
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.InputJsonDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.InputJsonDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputJsonDelta = "input_json_delta"
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.ThinkingDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.ThinkingDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thinkingDelta = "thinking_delta"
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.SignatureDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.SignatureDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signatureDelta = "signature_delta"
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.Citation {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("search_result_location") {
                    return .anthropicCitationSearchResultLocation(try OpenRouter.AnthropicCitationSearchResultLocation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("char_location") { return .anthropicCitationCharLocation(try OpenRouter.AnthropicCitationCharLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("page_location") { return .anthropicCitationPageLocation(try OpenRouter.AnthropicCitationPageLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("content_block_location") {
                    return .anthropicCitationContentBlockLocation(try OpenRouter.AnthropicCitationContentBlockLocation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search_result_location") {
                    return .anthropicCitationWebSearchResultLocation(try OpenRouter.AnthropicCitationWebSearchResultLocation.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicCitationCharLocation(let value): try OpenRouter.AnthropicCitationCharLocation.coder.json(value)
                case .anthropicCitationPageLocation(let value): try OpenRouter.AnthropicCitationPageLocation.coder.json(value)
                case .anthropicCitationContentBlockLocation(let value): try OpenRouter.AnthropicCitationContentBlockLocation.coder.json(value)
                case .anthropicCitationWebSearchResultLocation(let value): try OpenRouter.AnthropicCitationWebSearchResultLocation.coder.json(value)
                case .anthropicCitationSearchResultLocation(let value): try OpenRouter.AnthropicCitationSearchResultLocation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta {
    public enum Citation: Hashable, Sendable, JSON.Coded {
        indirect case anthropicCitationCharLocation(OpenRouter.AnthropicCitationCharLocation)
        indirect case anthropicCitationPageLocation(OpenRouter.AnthropicCitationPageLocation)
        indirect case anthropicCitationContentBlockLocation(OpenRouter.AnthropicCitationContentBlockLocation)
        indirect case anthropicCitationWebSearchResultLocation(OpenRouter.AnthropicCitationWebSearchResultLocation)
        indirect case anthropicCitationSearchResultLocation(OpenRouter.AnthropicCitationSearchResultLocation)
        case other(JSON)
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case citationsDelta = "citations_delta"
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.CompactionDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta.CompactionDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compactionDelta = "compaction_delta"
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text_delta") { return .textDelta(try OpenRouter.MessagesContentBlockDeltaEvent.Delta.TextDelta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_json_delta") { return .inputJsonDelta(try OpenRouter.MessagesContentBlockDeltaEvent.Delta.InputJsonDelta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("thinking_delta") { return .thinkingDelta(try OpenRouter.MessagesContentBlockDeltaEvent.Delta.ThinkingDelta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("signature_delta") { return .signatureDelta(try OpenRouter.MessagesContentBlockDeltaEvent.Delta.SignatureDelta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("citations_delta") { return .citationsDelta(try OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction_delta") {
                    return .compactionDelta(try OpenRouter.MessagesContentBlockDeltaEvent.Delta.CompactionDelta.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textDelta(let value): try OpenRouter.MessagesContentBlockDeltaEvent.Delta.TextDelta.coder.json(value)
                case .inputJsonDelta(let value): try OpenRouter.MessagesContentBlockDeltaEvent.Delta.InputJsonDelta.coder.json(value)
                case .thinkingDelta(let value): try OpenRouter.MessagesContentBlockDeltaEvent.Delta.ThinkingDelta.coder.json(value)
                case .signatureDelta(let value): try OpenRouter.MessagesContentBlockDeltaEvent.Delta.SignatureDelta.coder.json(value)
                case .citationsDelta(let value): try OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.coder.json(value)
                case .compactionDelta(let value): try OpenRouter.MessagesContentBlockDeltaEvent.Delta.CompactionDelta.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextDelta: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.TextDelta.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .textDelta
        }

        private init(text: String, type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.TextDelta.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputJsonDelta: Hashable, Sendable, JSON.Coded {
        public var partialJson: String
        public let type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.InputJsonDelta.TypeValue

        public init(partialJson: String) {
            self.partialJson = partialJson
            self.type = .inputJsonDelta
        }

        private init(partialJson: String, type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.InputJsonDelta.TypeValue) {
            self.partialJson = partialJson
            self.type = type
        }
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThinkingDelta: Hashable, Sendable, JSON.Coded {
        public var thinking: String
        public let type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.ThinkingDelta.TypeValue
        public var estimatedTokens: Int64?

        public init(thinking: String, estimatedTokens: Int64? = nil) {
            self.thinking = thinking
            self.estimatedTokens = estimatedTokens
            self.type = .thinkingDelta
        }

        private init(thinking: String, type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.ThinkingDelta.TypeValue, estimatedTokens: Int64?) {
            self.thinking = thinking
            self.type = type
            self.estimatedTokens = estimatedTokens
        }
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureDelta: Hashable, Sendable, JSON.Coded {
        public var signature: String
        public let type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.SignatureDelta.TypeValue

        public init(signature: String) {
            self.signature = signature
            self.type = .signatureDelta
        }

        private init(signature: String, type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.SignatureDelta.TypeValue) {
            self.signature = signature
            self.type = type
        }
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CitationsDelta: Hashable, Sendable, JSON.Coded {
        public var citation: OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.Citation
        public let type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.TypeValue

        public init(citation: OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.Citation) {
            self.citation = citation
            self.type = .citationsDelta
        }

        private init(citation: OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.Citation, type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta.TypeValue) {
            self.citation = citation
            self.type = type
        }
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.Delta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionDelta: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.CompactionDelta.TypeValue
        public var content: String?
        public var encryptedContent: String?

        public init(content: String? = nil, encryptedContent: String? = nil) {
            self.content = content
            self.encryptedContent = encryptedContent
            self.type = .compactionDelta
        }

        private init(type: OpenRouter.MessagesContentBlockDeltaEvent.Delta.CompactionDelta.TypeValue, content: String?, encryptedContent: String?) {
            self.type = type
            self.content = content
            self.encryptedContent = encryptedContent
        }
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesContentBlockDeltaEvent {
    public enum Delta: Hashable, Sendable, JSON.Coded {
        indirect case textDelta(OpenRouter.MessagesContentBlockDeltaEvent.Delta.TextDelta)
        indirect case inputJsonDelta(OpenRouter.MessagesContentBlockDeltaEvent.Delta.InputJsonDelta)
        indirect case thinkingDelta(OpenRouter.MessagesContentBlockDeltaEvent.Delta.ThinkingDelta)
        indirect case signatureDelta(OpenRouter.MessagesContentBlockDeltaEvent.Delta.SignatureDelta)
        indirect case citationsDelta(OpenRouter.MessagesContentBlockDeltaEvent.Delta.CitationsDelta)
        indirect case compactionDelta(OpenRouter.MessagesContentBlockDeltaEvent.Delta.CompactionDelta)
        case other(JSON)
    }
}

extension OpenRouter.MessagesContentBlockDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentBlockDelta = "content_block_delta"
    }
}
