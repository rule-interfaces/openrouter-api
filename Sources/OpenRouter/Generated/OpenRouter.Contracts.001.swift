public import HTTP
public import HTTP_Router_Interface
public import Interface
public import OpenRouter_Contracts_1
public import OpenRouter_Contracts_2
public import OpenRouter_Contracts_3
public import OpenRouter_Contracts_4

extension OpenRouterContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var activity: OpenRouterContracts1.Activity { get }
            var analytics: OpenRouterContracts1.Analytics { get }
            var apiKeyTags: OpenRouterContracts1.ApiKeyTags { get }
            var api: OpenRouterContracts1.Api { get }
            var audio: OpenRouterContracts1.Audio { get }
            var auth: OpenRouterContracts1.Auth { get }
            var batches: OpenRouterContracts1.Batches { get }
            var benchmarks: OpenRouterContracts1.Benchmarks { get }
            var byok: OpenRouterContracts1.Byok { get }
            var chat: OpenRouterContracts1.Chat { get }
            var classifications: OpenRouterContracts1.Classifications { get }
            var containers: OpenRouterContracts1.Containers { get }
            var credits: OpenRouterContracts1.Credits { get }
            var datasets: OpenRouterContracts1.Datasets { get }
            var decisions: OpenRouterContracts1.Decisions { get }
            var embeddings: OpenRouterContracts1.Embeddings { get }
            var endpoints: OpenRouterContracts1.Endpoints { get }
            var externalUsers: OpenRouterContracts1.ExternalUsers { get }
            var feedback: OpenRouterContracts1.Feedback { get }
            var files: OpenRouterContracts1.Files { get }
            var generation: OpenRouterContracts2.Generation { get }
            var guardrails: OpenRouterContracts2.Guardrails { get }
            var images: OpenRouterContracts2.Images { get }
            var key: OpenRouterContracts2.Key { get }
            var keys: OpenRouterContracts2.Keys { get }
            var messages: OpenRouterContracts2.Messages { get }
            var modelDetails: OpenRouterContracts2.ModelDetails { get }
            var models: OpenRouterContracts2.Models { get }
            var oauth: OpenRouterContracts2.Oauth { get }
            var observability: OpenRouterContracts2.Observability { get }
            var organization: OpenRouterContracts2.Organization { get }
            var presets: OpenRouterContracts3.Presets { get }
            var privateEndpoints: OpenRouterContracts3.PrivateEndpoints { get }
            var privateProviders: OpenRouterContracts3.PrivateProviders { get }
            var providers: OpenRouterContracts3.Providers { get }
            var rerank: OpenRouterContracts3.Rerank { get }
            var responses: OpenRouterContracts3.Responses { get }
            var routing: OpenRouterContracts3.Routing { get }
            var scim: OpenRouterContracts3.Scim { get }
            var systemone: OpenRouterContracts3.Systemone { get }
            var tools: OpenRouterContracts3.Tools { get }
            var vault: OpenRouterContracts3.Vault { get }
            var videos: OpenRouterContracts3.Videos { get }
            var workspaces: OpenRouterContracts4.Workspaces { get }
        }
    }
}

extension OpenRouterContracts.API: HTTP.Interface {}

extension OpenRouterContracts.API {
    public typealias Activity = OpenRouterContracts1.Activity
}

extension OpenRouterContracts.API {
    public typealias Analytics = OpenRouterContracts1.Analytics
}

extension OpenRouterContracts.API {
    public typealias ApiKeyTags = OpenRouterContracts1.ApiKeyTags
}

extension OpenRouterContracts.API {
    public typealias Api = OpenRouterContracts1.Api
}

extension OpenRouterContracts.API {
    public typealias Audio = OpenRouterContracts1.Audio
}

extension OpenRouterContracts.API {
    public typealias Auth = OpenRouterContracts1.Auth
}

extension OpenRouterContracts.API {
    public typealias Batches = OpenRouterContracts1.Batches
}

extension OpenRouterContracts.API {
    public typealias Benchmarks = OpenRouterContracts1.Benchmarks
}

extension OpenRouterContracts.API {
    public typealias Byok = OpenRouterContracts1.Byok
}

extension OpenRouterContracts.API {
    public typealias Chat = OpenRouterContracts1.Chat
}

extension OpenRouterContracts.API {
    public typealias Classifications = OpenRouterContracts1.Classifications
}

extension OpenRouterContracts.API {
    public typealias Containers = OpenRouterContracts1.Containers
}

extension OpenRouterContracts.API {
    public typealias Credits = OpenRouterContracts1.Credits
}

extension OpenRouterContracts.API {
    public typealias Datasets = OpenRouterContracts1.Datasets
}

extension OpenRouterContracts.API {
    public typealias Decisions = OpenRouterContracts1.Decisions
}

extension OpenRouterContracts.API {
    public typealias Embeddings = OpenRouterContracts1.Embeddings
}

extension OpenRouterContracts.API {
    public typealias Endpoints = OpenRouterContracts1.Endpoints
}

extension OpenRouterContracts.API {
    public typealias ExternalUsers = OpenRouterContracts1.ExternalUsers
}

extension OpenRouterContracts.API {
    public typealias Feedback = OpenRouterContracts1.Feedback
}

extension OpenRouterContracts.API {
    public typealias Files = OpenRouterContracts1.Files
}

extension OpenRouterContracts.API {
    public typealias Generation = OpenRouterContracts2.Generation
}

extension OpenRouterContracts.API {
    public typealias Guardrails = OpenRouterContracts2.Guardrails
}

extension OpenRouterContracts.API {
    public typealias Images = OpenRouterContracts2.Images
}

extension OpenRouterContracts.API {
    public typealias Key = OpenRouterContracts2.Key
}

extension OpenRouterContracts.API {
    public typealias Keys = OpenRouterContracts2.Keys
}

extension OpenRouterContracts.API {
    public typealias Messages = OpenRouterContracts2.Messages
}

extension OpenRouterContracts.API {
    public typealias ModelDetails = OpenRouterContracts2.ModelDetails
}

extension OpenRouterContracts.API {
    public typealias Models = OpenRouterContracts2.Models
}

extension OpenRouterContracts.API {
    public typealias Oauth = OpenRouterContracts2.Oauth
}

extension OpenRouterContracts.API {
    public typealias Observability = OpenRouterContracts2.Observability
}

extension OpenRouterContracts.API {
    public typealias Organization = OpenRouterContracts2.Organization
}

extension OpenRouterContracts.API {
    public typealias Presets = OpenRouterContracts3.Presets
}

extension OpenRouterContracts.API {
    public typealias PrivateEndpoints = OpenRouterContracts3.PrivateEndpoints
}

extension OpenRouterContracts.API {
    public typealias PrivateProviders = OpenRouterContracts3.PrivateProviders
}

extension OpenRouterContracts.API {
    public typealias Providers = OpenRouterContracts3.Providers
}

extension OpenRouterContracts.API {
    public typealias Rerank = OpenRouterContracts3.Rerank
}

extension OpenRouterContracts.API {
    public typealias Responses = OpenRouterContracts3.Responses
}

extension OpenRouterContracts.API {
    public typealias Routing = OpenRouterContracts3.Routing
}

extension OpenRouterContracts.API {
    public typealias Scim = OpenRouterContracts3.Scim
}

extension OpenRouterContracts.API {
    public typealias Systemone = OpenRouterContracts3.Systemone
}

extension OpenRouterContracts.API {
    public typealias Tools = OpenRouterContracts3.Tools
}

extension OpenRouterContracts.API {
    public typealias Vault = OpenRouterContracts3.Vault
}

extension OpenRouterContracts.API {
    public typealias Videos = OpenRouterContracts3.Videos
}

extension OpenRouterContracts.API {
    public typealias Workspaces = OpenRouterContracts4.Workspaces
}
