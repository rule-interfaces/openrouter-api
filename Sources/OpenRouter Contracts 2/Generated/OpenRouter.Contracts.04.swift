public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts2.Feedback.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.ProductFeedbackReceipt
        }
    }
}

extension OpenRouterContracts2.Feedback: HTTP.Interface {}

extension OpenRouterContracts2.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/feedback"
        HTTP.Body.json(OpenRouterContracts2.Feedback.Request.Create.self)
    }
}

extension OpenRouterContracts2.Feedback {
    public enum Request {}
}

extension OpenRouterContracts2.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var details: String
        public var impact: OpenRouterContracts2.Feedback.Request.Create.Impact
        public var summary: String
        public var type: OpenRouterContracts2.Feedback.Request.Create.TypeValue
        public var actual: String?
        public var expected: String?
        public var otherType: String?
        public var source: OpenRouterContracts2.Feedback.Request.Create.Source?
        public var submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var task: String?
        public var tool: String?
        public var topic: String?
        public var userConsented: Bool?

        public init(
            details: String,
            impact: OpenRouterContracts2.Feedback.Request.Create.Impact,
            summary: String,
            type: OpenRouterContracts2.Feedback.Request.Create.TypeValue,
            actual: String? = nil,
            expected: String? = nil,
            otherType: String? = nil,
            source: OpenRouterContracts2.Feedback.Request.Create.Source? = nil,
            submissionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            task: String? = nil,
            tool: String? = nil,
            topic: String? = nil,
            userConsented: Bool? = nil
        ) {
            self.details = details
            self.impact = impact
            self.summary = summary
            self.type = type
            self.actual = actual
            self.expected = expected
            self.otherType = otherType
            self.source = source
            self.submissionId = submissionId
            self.task = task
            self.tool = tool
            self.topic = topic
            self.userConsented = userConsented
        }
    }
}

extension OpenRouterContracts2.Feedback.Request.Create.Impact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocked": .blocked
            case "worked_around": .workedAround
            case "friction": .friction
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "blocked"
        case .workedAround: "worked_around"
        case .friction: "friction"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Feedback.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "ori": .ori
            case "web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .ori: "ori"
        case .web: "web"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Feedback.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bug": .bug
            case "friction": .friction
            case "feature": .feature
            case "docs": .docs
            case "praise": .praise
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bug: "bug"
        case .friction: "friction"
        case .feature: "feature"
        case .docs: "docs"
        case .praise: "praise"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension OpenRouterContracts2.Feedback.Request.Create {
    public enum Impact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case workedAround
        case friction
        case none
        case other(String)
    }
}

extension OpenRouterContracts2.Feedback.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case ori
        case web
        case other(String)
    }
}

extension OpenRouterContracts2.Feedback.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bug
        case friction
        case feature
        case docs
        case praise
        case other
        case otherValue(String)
    }
}
