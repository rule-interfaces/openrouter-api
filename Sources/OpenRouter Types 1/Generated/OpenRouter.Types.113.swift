public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContentCacheControl: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ChatContentCacheControl.TypeValue
        public var ttl: OpenRouter.ChatContentCacheControl.Ttl?

        public init(ttl: OpenRouter.ChatContentCacheControl.Ttl? = nil) {
            self.ttl = ttl
            self.type = .ephemeral
        }

        private init(type: OpenRouter.ChatContentCacheControl.TypeValue, ttl: OpenRouter.ChatContentCacheControl.Ttl?) {
            self.type = type
            self.ttl = ttl
        }
    }
}

extension OpenRouter.ChatContentCacheControl.Ttl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "5m": ._5M
            case "1h": ._1H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._5M: "5m"
        case ._1H: "1h"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ChatContentCacheControl.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatContentCacheControl {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _5M
        case _1H
        case other(String)
    }
}

extension OpenRouter.ChatContentCacheControl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ephemeral
    }
}
