public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterBuiltinEntry: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.ContentFilterBuiltinEntry.Action
        public var slug: OpenRouter.ContentFilterBuiltinEntry.Slug
        public var label: String?
        public var scanScope: OpenRouter.ContentFilterBuiltinEntry.ScanScope?

        public init(
            action: OpenRouter.ContentFilterBuiltinEntry.Action,
            slug: OpenRouter.ContentFilterBuiltinEntry.Slug,
            label: String? = nil,
            scanScope: OpenRouter.ContentFilterBuiltinEntry.ScanScope? = nil
        ) {
            self.action = action
            self.slug = slug
            self.label = label
            self.scanScope = scanScope
        }
    }
}

extension OpenRouter.ContentFilterBuiltinEntry.Action {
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

extension OpenRouter.ContentFilterBuiltinEntry.ScanScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user_only": .userOnly
            case "all_messages": .allMessages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userOnly: "user_only"
        case .allMessages: "all_messages"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ContentFilterBuiltinEntry.Slug {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "phone": .phone
            case "ssn": .ssn
            case "credit-card": .creditCard
            case "ip-address": .ipAddress
            case "secrets": .secrets
            case "person-name": .personName
            case "address": .address
            case "regex-prompt-injection": .regexPromptInjection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .phone: "phone"
        case .ssn: "ssn"
        case .creditCard: "credit-card"
        case .ipAddress: "ip-address"
        case .secrets: "secrets"
        case .personName: "person-name"
        case .address: "address"
        case .regexPromptInjection: "regex-prompt-injection"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ContentFilterBuiltinEntry {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redact
        case block
        case flag
        case other(String)
    }
}

extension OpenRouter.ContentFilterBuiltinEntry {
    public enum ScanScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userOnly
        case allMessages
        case other(String)
    }
}

extension OpenRouter.ContentFilterBuiltinEntry {
    public enum Slug: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case phone
        case ssn
        case creditCard
        case ipAddress
        case secrets
        case personName
        case address
        case regexPromptInjection
        case other(String)
    }
}
