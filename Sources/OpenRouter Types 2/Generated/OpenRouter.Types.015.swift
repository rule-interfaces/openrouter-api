public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductFeedbackReceipt: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ProductFeedbackReceipt.Data

        public init(data: OpenRouter.ProductFeedbackReceipt.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.ProductFeedbackReceipt.Data.ReviewRequired {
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

extension OpenRouter.ProductFeedbackReceipt.Data.Success {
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

extension OpenRouter.ProductFeedbackReceipt.Data {
    public enum ReviewRequired: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension OpenRouter.ProductFeedbackReceipt.Data {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension OpenRouter.ProductFeedbackReceipt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var feedbackItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let reviewRequired: OpenRouter.ProductFeedbackReceipt.Data.ReviewRequired
        public let success: OpenRouter.ProductFeedbackReceipt.Data.Success

        public init(feedbackItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.feedbackItemId = feedbackItemId
            self.reviewRequired = .`true`
            self.success = .`true`
        }

        private init(
            feedbackItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            reviewRequired: OpenRouter.ProductFeedbackReceipt.Data.ReviewRequired,
            success: OpenRouter.ProductFeedbackReceipt.Data.Success
        ) {
            self.feedbackItemId = feedbackItemId
            self.reviewRequired = reviewRequired
            self.success = success
        }
    }
}
