public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouterContracts3.Vault.Interns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EffectiveSecrets: EffectiveSecrets.Interface, Sendable {
        public protocol Interface {
            func list(
                internId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts3.Vault.Interns.EffectiveSecrets.Request.ListQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.VaultEffectiveSecretListResponse
        }
    }
}

extension OpenRouterContracts3.Vault.Interns.EffectiveSecrets: HTTP.Interface {}

extension OpenRouterContracts3.Vault.Interns.EffectiveSecrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/vault/interns"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "effective-secrets"
        HTTP.Query.form(OpenRouterContracts3.Vault.Interns.EffectiveSecrets.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Vault.Interns.EffectiveSecrets {
    public enum Request {}
}

extension OpenRouterContracts3.Vault.Interns.EffectiveSecrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}
