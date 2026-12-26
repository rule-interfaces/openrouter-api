public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    public enum ProviderRoutingListRef: Hashable, Sendable, JSON.Coded {
        indirect case `default`(OpenRouter.ProviderRoutingListRef.Default)
        indirect case model(OpenRouter.ProviderRoutingListRef.Model)
        case other(JSON)
    }
}

extension OpenRouter.ProviderRoutingListRef.Default.Level {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingListRef.Default {
    public enum Level: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension OpenRouter.ProviderRoutingListRef.Model.Level {
    public var description: String { rawValue }
}

extension OpenRouter.ProviderRoutingListRef.Model {
    public enum Level: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}

extension OpenRouter.ProviderRoutingListRef {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["level"] == .string("model") { return .model(try OpenRouter.ProviderRoutingListRef.Model.coder.parse(json: json)) }
                if json.isObject && json["level"] == .string("default") { return .`default`(try OpenRouter.ProviderRoutingListRef.Default.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try OpenRouter.ProviderRoutingListRef.Default.coder.json(value)
                case .model(let value): try OpenRouter.ProviderRoutingListRef.Model.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ProviderRoutingListRef {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Default: Hashable, Sendable, JSON.Coded {
        public let level: OpenRouter.ProviderRoutingListRef.Default.Level

        public init() {
            self.level = .`default`
        }

        private init(level: OpenRouter.ProviderRoutingListRef.Default.Level) {
            self.level = level
        }
    }
}

extension OpenRouter.ProviderRoutingListRef {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var key: String
        public let level: OpenRouter.ProviderRoutingListRef.Model.Level

        public init(key: String) {
            self.key = key
            self.level = .model
        }

        private init(key: String, level: OpenRouter.ProviderRoutingListRef.Model.Level) {
            self.key = key
            self.level = level
        }
    }
}
