import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_3

extension OpenRouterContracts1.Credits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Purchases: Purchases.Interface, Sendable {
        public protocol Interface {
            var setup: OpenRouterContracts1.Credits.Purchases.Setup { get }
            var skill: OpenRouterContracts1.Credits.Purchases.Skill { get }
            func get() async throws(OpenRouter.Failure) -> String
            func create(
                _ headers: OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders,
                _ request: OpenRouterContracts1.Credits.Purchases.Request.Create
            ) async throws(OpenRouter.Failure) -> HTTP.Reply.Message<OpenRouterContracts1.Credits.Purchases.Reply.CreateHeaders, OpenRouter.CreditPurchaseResponse>
            func get(id: String) async throws(OpenRouter.Failure) -> OpenRouter.CreditPurchaseResponse
        }
    }
}

extension OpenRouterContracts1.Credits.Purchases: HTTP.Interface {}

extension OpenRouterContracts1.Credits.Purchases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/credits/purchases"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, OpenRouter.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: OpenRouter.Failure.refusal)
    }
}

extension OpenRouterContracts1.Credits.Purchases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/credits/purchases"
        HTTP.Header.record(OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders.self)
        HTTP.Body.json(OpenRouterContracts1.Credits.Purchases.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OpenRouterContracts1.Credits.Purchases.Reply.CreateHeaders>, HTTP.Reply.JSON<OpenRouter.CreditPurchaseResponse.Codec>>,
            OpenRouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(OpenRouterContracts1.Credits.Purchases.Reply.CreateHeaders.self), HTTP.Reply.JSON(OpenRouter.CreditPurchaseResponse.coder)),
            or: OpenRouter.Failure.refusal
        )
    }
}

extension OpenRouterContracts1.Credits.Purchases.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/credits/purchases/SKILL.md", "api/v1/credits/purchases/setup")
        "api/v1/credits/purchases"
        \.id
    }
}

extension OpenRouterContracts1.Credits.Purchases {
    public enum Request {}
}

extension OpenRouterContracts1.Credits.Purchases.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String

        public init(idempotencyKey: String) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts1.Credits.Purchases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var creditAmountUsd: String

        public init(creditAmountUsd: String) {
            self.creditAmountUsd = creditAmountUsd
        }
    }
}

extension OpenRouterContracts1.Credits.Purchases {
    public enum Reply {}
}

extension OpenRouterContracts1.Credits.Purchases.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String
        public var paymentReceipt: String?

        public init(location: String, paymentReceipt: String? = nil) {
            self.location = location
            self.paymentReceipt = paymentReceipt
        }
    }
}

extension OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts1.Credits.Purchases.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String

        public init(idempotencyKey: String) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenRouterContracts1.Credits.Purchases.Reply.CreateHeaders {
    public static var names: [String] { ["Location", "Payment-Receipt"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, paymentReceipt: values.paymentReceipt)
    }

    public var values: Values { .init(location: location, paymentReceipt: paymentReceipt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts1.Credits.Purchases.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String
        @Named("Payment-Receipt")
        public var paymentReceipt: String?

        public init(location: String, paymentReceipt: String? = nil) {
            self.location = location
            self.paymentReceipt = paymentReceipt
        }
    }
}
