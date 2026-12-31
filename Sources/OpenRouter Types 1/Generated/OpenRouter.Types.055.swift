public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterEntry: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.ContentFilterEntry.Action
        public var pattern: String
        public var label: String?
        public var name: String?

        public init(action: OpenRouter.ContentFilterEntry.Action, pattern: String, label: String? = nil, name: String? = nil) {
            self.action = action
            self.pattern = pattern
            self.label = label
            self.name = name
        }
    }
}

extension OpenRouter.ContentFilterEntry.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redact": .redact
            case "block": .block
            case "flag": .flag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redact: "redact"
        case .block: "block"
        case .flag: "flag"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ContentFilterEntry {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redact
        case block
        case flag
        case other(String)
    }
}
