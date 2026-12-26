public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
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

extension OpenRouterContracts3.Vault.Interns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouterContracts3.Vault.Interns.Connections.Reply.List
        }
    }
}

extension OpenRouterContracts3.Vault.Interns.Connections: HTTP.Interface {}

extension OpenRouterContracts3.Vault.Interns.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/vault/interns"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "connections"
    }
}

extension OpenRouterContracts3.Vault.Interns.Connections {
    public enum Reply {}
}

extension OpenRouterContracts3.Vault.Interns.Connections.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouterContracts3.Vault.Interns.Connections.Reply.List.Data]
        public var routing: OpenRouter.VaultRoutingTable?
        public var routingText: String?

        public init(data: [OpenRouterContracts3.Vault.Interns.Connections.Reply.List.Data], routing: OpenRouter.VaultRoutingTable? = nil, routingText: String? = nil) {
            self.data = data
            self.routing = routing
            self.routingText = routingText
        }
    }
}

extension OpenRouterContracts3.Vault.Interns.Connections.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}
