public import JSON
public import JSON_Macros

extension OpenRouter {
    public enum ContainerNetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(OpenRouter.ContainerNetworkPolicy.Disabled)
        indirect case allowlist(OpenRouter.ContainerNetworkPolicy.Allowlist)
        case other(JSON)
    }
}

extension OpenRouter.ContainerNetworkPolicy.Disabled.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContainerNetworkPolicy.Disabled {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension OpenRouter.ContainerNetworkPolicy.Allowlist.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContainerNetworkPolicy.Allowlist {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowlist
    }
}

extension OpenRouter.ContainerNetworkPolicy {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowlist") { return .allowlist(try OpenRouter.ContainerNetworkPolicy.Allowlist.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("disabled") { return .disabled(try OpenRouter.ContainerNetworkPolicy.Disabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try OpenRouter.ContainerNetworkPolicy.Disabled.coder.json(value)
                case .allowlist(let value): try OpenRouter.ContainerNetworkPolicy.Allowlist.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ContainerNetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disabled: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ContainerNetworkPolicy.Disabled.TypeValue

        public init() {
            self.type = .disabled
        }

        private init(type: OpenRouter.ContainerNetworkPolicy.Disabled.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ContainerNetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allowlist: Hashable, Sendable, JSON.Coded {
        public var allowedDomains: [String]
        public let type: OpenRouter.ContainerNetworkPolicy.Allowlist.TypeValue

        public init(allowedDomains: [String]) {
            self.allowedDomains = allowedDomains
            self.type = .allowlist
        }

        private init(allowedDomains: [String], type: OpenRouter.ContainerNetworkPolicy.Allowlist.TypeValue) {
            self.allowedDomains = allowedDomains
            self.type = type
        }
    }
}
