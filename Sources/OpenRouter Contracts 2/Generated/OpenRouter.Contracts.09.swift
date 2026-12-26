public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouterContracts2.Generation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts2.Generation.Feedback.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.SubmitGenerationFeedbackResponse
        }
    }
}

extension OpenRouterContracts2.Generation.Feedback: HTTP.Interface {}

extension OpenRouterContracts2.Generation.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/generation/feedback"
        HTTP.Body.json(OpenRouterContracts2.Generation.Feedback.Request.Create.self)
    }
}

extension OpenRouterContracts2.Generation.Feedback {
    public enum Request {}
}

extension OpenRouterContracts2.Generation.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var category: OpenRouterContracts2.Generation.Feedback.Request.Create.Category
        public var generationId: String
        public var comment: String?

        public init(category: OpenRouterContracts2.Generation.Feedback.Request.Create.Category, generationId: String, comment: String? = nil) {
            self.category = category
            self.generationId = generationId
            self.comment = comment
        }
    }
}

extension OpenRouterContracts2.Generation.Feedback.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "latency": .latency
            case "incoherence": .incoherence
            case "incorrect_response": .incorrectResponse
            case "formatting": .formatting
            case "billing": .billing
            case "api_error": .apiError
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .latency: "latency"
        case .incoherence: "incoherence"
        case .incorrectResponse: "incorrect_response"
        case .formatting: "formatting"
        case .billing: "billing"
        case .apiError: "api_error"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension OpenRouterContracts2.Generation.Feedback.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case latency
        case incoherence
        case incorrectResponse
        case formatting
        case billing
        case apiError
        case other
        case otherValue(String)
    }
}
