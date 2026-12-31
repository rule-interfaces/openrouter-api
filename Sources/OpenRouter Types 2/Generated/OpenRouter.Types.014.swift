public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitGenerationFeedbackResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.SubmitGenerationFeedbackResponse.Data

        public init(data: OpenRouter.SubmitGenerationFeedbackResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.SubmitGenerationFeedbackResponse.Data.Success {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension OpenRouter.SubmitGenerationFeedbackResponse.Data {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension OpenRouter.SubmitGenerationFeedbackResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let success: OpenRouter.SubmitGenerationFeedbackResponse.Data.Success

        public init() {
            self.success = .`true`
        }

        private init(success: OpenRouter.SubmitGenerationFeedbackResponse.Data.Success) {
            self.success = success
        }
    }
}
