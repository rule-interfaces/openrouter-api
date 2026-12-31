public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.AlignmentPlugin.Id
        public var rules: [OpenRouter.AlignmentRule]
        public var instruct: Bool?
        public var maxRetries: Int64?
        public var mode: OpenRouter.AlignmentPlugin.Mode?
        public var threshold: Double?

        public init(rules: [OpenRouter.AlignmentRule], instruct: Bool? = nil, maxRetries: Int64? = nil, mode: OpenRouter.AlignmentPlugin.Mode? = nil, threshold: Double? = nil) {
            self.rules = rules
            self.instruct = instruct
            self.maxRetries = maxRetries
            self.mode = mode
            self.threshold = threshold
            self.id = .alignment
        }

        private init(id: OpenRouter.AlignmentPlugin.Id, rules: [OpenRouter.AlignmentRule], instruct: Bool?, maxRetries: Int64?, mode: OpenRouter.AlignmentPlugin.Mode?, threshold: Double?) {
            self.id = id
            self.rules = rules
            self.instruct = instruct
            self.maxRetries = maxRetries
            self.mode = mode
            self.threshold = threshold
        }
    }
}

extension OpenRouter.AlignmentPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.AlignmentPlugin.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforce": .enforce
            case "audit": .audit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforce: "enforce"
        case .audit: "audit"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AlignmentPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alignment
    }
}

extension OpenRouter.AlignmentPlugin {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case audit
        case other(String)
    }
}
