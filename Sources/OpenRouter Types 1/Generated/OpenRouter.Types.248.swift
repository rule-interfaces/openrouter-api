public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanCapability: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.BooleanCapability.TypeValue

        public init() {
            self.type = .boolean
        }

        private init(type: OpenRouter.BooleanCapability.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.BooleanCapability.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.BooleanCapability {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}
