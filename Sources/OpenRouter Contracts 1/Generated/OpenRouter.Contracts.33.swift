public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credits: Credits.Interface, Sendable {
        public protocol Interface {
            var coinbase: OpenRouterContracts1.Credits.Coinbase { get }
            var purchases: OpenRouterContracts1.Credits.Purchases { get }
            func get() async throws(OpenRouter.Failure) -> OpenRouterContracts1.Credits.Reply.Get
        }
    }
}

extension OpenRouterContracts1.Credits: HTTP.Interface {}

extension OpenRouterContracts1.Credits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/credits"
    }
}

extension OpenRouterContracts1.Credits {
    public enum Reply {}
}

extension OpenRouterContracts1.Credits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts1.Credits.Reply.Get.Data

        public init(data: OpenRouterContracts1.Credits.Reply.Get.Data) {
            self.data = data
        }
    }
}

extension OpenRouterContracts1.Credits.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var totalCredits: Double
        public var totalUsage: Double
        public var grantCredits: Double?
        public var grantUsage: Double?

        public init(totalCredits: Double, totalUsage: Double, grantCredits: Double? = nil, grantUsage: Double? = nil) {
            self.totalCredits = totalCredits
            self.totalUsage = totalUsage
            self.grantCredits = grantCredits
            self.grantUsage = grantUsage
        }
    }
}
