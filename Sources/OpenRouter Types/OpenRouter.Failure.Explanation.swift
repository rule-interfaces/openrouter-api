import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: Refused?

        public init(error: Refused? = nil) {
            self.error = error
        }
    }
}

extension OpenRouter.Failure.Explanation {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Refused: JSON.Coded, Hashable, Sendable {
        public var code: Swift.Int64?
        public var message: Swift.String?

        public init(code: Swift.Int64? = nil, message: Swift.String? = nil) {
            self.code = code
            self.message = message
        }
    }
}
