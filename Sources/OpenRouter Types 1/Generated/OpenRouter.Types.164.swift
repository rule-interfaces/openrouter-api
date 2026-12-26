public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorEvent: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var sequenceNumber: Int64
        public let type: OpenRouter.ErrorEvent.TypeValue
        public var code: String?
        public var param: String?

        public init(message: String, sequenceNumber: Int64, code: String? = nil, param: String? = nil) {
            self.message = message
            self.sequenceNumber = sequenceNumber
            self.code = code
            self.param = param
            self.type = .error
        }

        private init(message: String, sequenceNumber: Int64, type: OpenRouter.ErrorEvent.TypeValue, code: String?, param: String?) {
            self.message = message
            self.sequenceNumber = sequenceNumber
            self.type = type
            self.code = code
            self.param = param
        }
    }
}

extension OpenRouter.ErrorEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ErrorEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
