public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnumCapability: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.EnumCapability.TypeValue
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.EnumCapability.TypeValue, values: [String]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.EnumCapability.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.EnumCapability {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}
