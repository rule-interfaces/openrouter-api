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
public import OpenRouter_Types_4

extension OpenRouterContracts3.Vault.Interns.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func create(
                internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts3.Vault.Interns.Secrets.Copy.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretCopyResponse
        }
    }
}

extension OpenRouterContracts3.Vault.Interns.Secrets.Copy: HTTP.Interface {}

extension OpenRouterContracts3.Vault.Interns.Secrets.Copy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/vault/interns"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "secrets/copy"
        HTTP.Body.json(OpenRouterContracts3.Vault.Interns.Secrets.Copy.Request.Create.self)
    }
}

extension OpenRouterContracts3.Vault.Interns.Secrets.Copy {
    public enum Request {}
}

extension OpenRouterContracts3.Vault.Interns.Secrets.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var names: [String]

        public init(names: [String]) {
            self.names = names
        }
    }
}
