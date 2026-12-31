public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenStreamErrorEvent: Hashable, Sendable, JSON.Coded {
        public var error: OpenRouter.ImageGenStreamErrorEvent.Error
        public let type: OpenRouter.ImageGenStreamErrorEvent.TypeValue

        public init(error: OpenRouter.ImageGenStreamErrorEvent.Error) {
            self.error = error
            self.type = .error
        }

        private init(error: OpenRouter.ImageGenStreamErrorEvent.Error, type: OpenRouter.ImageGenStreamErrorEvent.TypeValue) {
            self.error = error
            self.type = type
        }
    }
}

extension OpenRouter.ImageGenStreamErrorEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenStreamErrorEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: String?
        public var param: String?
        public var type: String?

        public init(message: String, code: String? = nil, param: String? = nil, type: String? = nil) {
            self.message = message
            self.code = code
            self.param = param
            self.type = type
        }
    }
}

extension OpenRouter.ImageGenStreamErrorEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
