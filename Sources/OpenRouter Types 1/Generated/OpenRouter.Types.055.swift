public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterBuiltinEntryInput: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.ContentFilterBuiltinEntryInput.Action
        public var slug: OpenRouter.ContentFilterBuiltinEntryInput.Slug
        public var label: String?
        public var scanScope: OpenRouter.ContentFilterBuiltinEntryInput.ScanScope?

        public init(
            action: OpenRouter.ContentFilterBuiltinEntryInput.Action,
            slug: OpenRouter.ContentFilterBuiltinEntryInput.Slug,
            label: String? = nil,
            scanScope: OpenRouter.ContentFilterBuiltinEntryInput.ScanScope? = nil
        ) {
            self.action = action
            self.slug = slug
            self.label = label
            self.scanScope = scanScope
        }
    }
}

extension OpenRouter.ContentFilterBuiltinEntryInput.Action {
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

extension OpenRouter.ContentFilterBuiltinEntryInput.ScanScope {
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

extension OpenRouter.ContentFilterBuiltinEntryInput.Slug {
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

extension OpenRouter.ContentFilterBuiltinEntryInput {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redact
        case block
        case flag
        case other(String)
    }
}

extension OpenRouter.ContentFilterBuiltinEntryInput {
    public enum ScanScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userOnly
        case allMessages
        case other(String)
    }
}

extension OpenRouter.ContentFilterBuiltinEntryInput {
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
