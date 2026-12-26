public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var members: OpenRouterContracts3.Workspaces.Members { get }
            var budgets: OpenRouterContracts3.Workspaces.Budgets { get }
            func list(_ query: OpenRouterContracts3.Workspaces.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListWorkspacesResponse
            func create(_ request: OpenRouterContracts3.Workspaces.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.CreateWorkspaceResponse
            func get(id: String) async throws(OpenRouter.Failure) -> OpenRouter.GetWorkspaceResponse
            func update(id: String, _ request: OpenRouterContracts3.Workspaces.Request.Update) async throws(OpenRouter.Failure) -> OpenRouter.UpdateWorkspaceResponse
            func delete(id: String, _ query: OpenRouterContracts3.Workspaces.Request.DeleteQuery) async throws(OpenRouter.Failure) -> OpenRouter.DeleteWorkspaceResponse
        }
    }
}

extension OpenRouterContracts3.Workspaces: HTTP.Interface {}

extension OpenRouterContracts3.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces"
        HTTP.Query.form(OpenRouterContracts3.Workspaces.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces"
        HTTP.Body.json(OpenRouterContracts3.Workspaces.Request.Create.self)
    }
}

extension OpenRouterContracts3.Workspaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces"
        \.id
    }
}

extension OpenRouterContracts3.Workspaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/workspaces"
        \.id
        HTTP.Body.json(OpenRouterContracts3.Workspaces.Request.Update.self)
    }
}

extension OpenRouterContracts3.Workspaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces"
        \.id
        HTTP.Query.form(OpenRouterContracts3.Workspaces.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts3.Workspaces {
    public enum Request {}
}

extension OpenRouterContracts3.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension OpenRouterContracts3.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var slug: String
        public var defaultImageModel: String?
        public var defaultProviderSort: String?
        public var defaultTextModel: String?
        public var description: String?
        public var disabledServerTools: [OpenRouterContracts3.Workspaces.Request.Create.DisabledServerTools]?
        public var ioLoggingApiKeyIds: [Int64]?
        public var ioLoggingSamplingRate: Double?
        public var isDataDiscountLoggingEnabled: Bool?
        public var isObservabilityBroadcastEnabled: Bool?
        public var isObservabilityIoLoggingEnabled: Bool?

        public init(
            name: String,
            slug: String,
            defaultImageModel: String? = nil,
            defaultProviderSort: String? = nil,
            defaultTextModel: String? = nil,
            description: String? = nil,
            disabledServerTools: [OpenRouterContracts3.Workspaces.Request.Create.DisabledServerTools]? = nil,
            ioLoggingApiKeyIds: [Int64]? = nil,
            ioLoggingSamplingRate: Double? = nil,
            isDataDiscountLoggingEnabled: Bool? = nil,
            isObservabilityBroadcastEnabled: Bool? = nil,
            isObservabilityIoLoggingEnabled: Bool? = nil
        ) {
            self.name = name
            self.slug = slug
            self.defaultImageModel = defaultImageModel
            self.defaultProviderSort = defaultProviderSort
            self.defaultTextModel = defaultTextModel
            self.description = description
            self.disabledServerTools = disabledServerTools
            self.ioLoggingApiKeyIds = ioLoggingApiKeyIds
            self.ioLoggingSamplingRate = ioLoggingSamplingRate
            self.isDataDiscountLoggingEnabled = isDataDiscountLoggingEnabled
            self.isObservabilityBroadcastEnabled = isObservabilityBroadcastEnabled
            self.isObservabilityIoLoggingEnabled = isObservabilityIoLoggingEnabled
        }
    }
}

extension OpenRouterContracts3.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var apiKeyTagPolicy: OpenRouterContracts3.Workspaces.Request.Update.ApiKeyTagPolicy?
        public var defaultImageModel: String?
        public var defaultProviderSort: String?
        public var defaultTextModel: String?
        public var description: String?
        public var disabledServerTools: [OpenRouterContracts3.Workspaces.Request.Update.DisabledServerTools]?
        public var ioLoggingApiKeyIds: [Int64]?
        public var ioLoggingSamplingRate: Double?
        public var isDataDiscountLoggingEnabled: Bool?
        public var isObservabilityBroadcastEnabled: Bool?
        public var isObservabilityIoLoggingEnabled: Bool?
        public var name: String?
        public var shadowApiKeyHash: String?
        public var slug: String?

        public init(
            apiKeyTagPolicy: OpenRouterContracts3.Workspaces.Request.Update.ApiKeyTagPolicy? = nil,
            defaultImageModel: String? = nil,
            defaultProviderSort: String? = nil,
            defaultTextModel: String? = nil,
            description: String? = nil,
            disabledServerTools: [OpenRouterContracts3.Workspaces.Request.Update.DisabledServerTools]? = nil,
            ioLoggingApiKeyIds: [Int64]? = nil,
            ioLoggingSamplingRate: Double? = nil,
            isDataDiscountLoggingEnabled: Bool? = nil,
            isObservabilityBroadcastEnabled: Bool? = nil,
            isObservabilityIoLoggingEnabled: Bool? = nil,
            name: String? = nil,
            shadowApiKeyHash: String? = nil,
            slug: String? = nil
        ) {
            self.apiKeyTagPolicy = apiKeyTagPolicy
            self.defaultImageModel = defaultImageModel
            self.defaultProviderSort = defaultProviderSort
            self.defaultTextModel = defaultTextModel
            self.description = description
            self.disabledServerTools = disabledServerTools
            self.ioLoggingApiKeyIds = ioLoggingApiKeyIds
            self.ioLoggingSamplingRate = ioLoggingSamplingRate
            self.isDataDiscountLoggingEnabled = isDataDiscountLoggingEnabled
            self.isObservabilityBroadcastEnabled = isObservabilityBroadcastEnabled
            self.isObservabilityIoLoggingEnabled = isObservabilityIoLoggingEnabled
            self.name = name
            self.shadowApiKeyHash = shadowApiKeyHash
            self.slug = slug
        }
    }
}

extension OpenRouterContracts3.Workspaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var confirmDefaultWorkspaceDeletion: Bool?

        public init(confirmDefaultWorkspaceDeletion: Bool? = nil) {
            self.confirmDefaultWorkspaceDeletion = confirmDefaultWorkspaceDeletion
        }
    }
}

extension OpenRouterContracts3.Workspaces.Request.Create.DisabledServerTools {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openrouter:advisor": .openrouterAdvisor
            case "openrouter:apply_patch": .openrouterApplyPatch
            case "openrouter:bash": .openrouterBash
            case "openrouter:datetime": .openrouterDatetime
            case "openrouter:fusion": .openrouterFusion
            case "openrouter:image_generation": .openrouterImageGeneration
            case "openrouter:mcp": .openrouterMcp
            case "openrouter:experimental__search_models": .openrouterExperimentalSearchModels
            case "openrouter:shell": .openrouterShell
            case "openrouter:subagent": .openrouterSubagent
            case "openrouter:tool_search": .openrouterToolSearch
            case "openrouter:web_fetch": .openrouterWebFetch
            case "openrouter:web_search": .openrouterWebSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openrouterAdvisor: "openrouter:advisor"
        case .openrouterApplyPatch: "openrouter:apply_patch"
        case .openrouterBash: "openrouter:bash"
        case .openrouterDatetime: "openrouter:datetime"
        case .openrouterFusion: "openrouter:fusion"
        case .openrouterImageGeneration: "openrouter:image_generation"
        case .openrouterMcp: "openrouter:mcp"
        case .openrouterExperimentalSearchModels: "openrouter:experimental__search_models"
        case .openrouterShell: "openrouter:shell"
        case .openrouterSubagent: "openrouter:subagent"
        case .openrouterToolSearch: "openrouter:tool_search"
        case .openrouterWebFetch: "openrouter:web_fetch"
        case .openrouterWebSearch: "openrouter:web_search"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Workspaces.Request.Create {
    public enum DisabledServerTools: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openrouterAdvisor
        case openrouterApplyPatch
        case openrouterBash
        case openrouterDatetime
        case openrouterFusion
        case openrouterImageGeneration
        case openrouterMcp
        case openrouterExperimentalSearchModels
        case openrouterShell
        case openrouterSubagent
        case openrouterToolSearch
        case openrouterWebFetch
        case openrouterWebSearch
        case other(String)
    }
}

extension OpenRouterContracts3.Workspaces.Request.Update.DisabledServerTools {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openrouter:advisor": .openrouterAdvisor
            case "openrouter:apply_patch": .openrouterApplyPatch
            case "openrouter:bash": .openrouterBash
            case "openrouter:datetime": .openrouterDatetime
            case "openrouter:fusion": .openrouterFusion
            case "openrouter:image_generation": .openrouterImageGeneration
            case "openrouter:mcp": .openrouterMcp
            case "openrouter:experimental__search_models": .openrouterExperimentalSearchModels
            case "openrouter:shell": .openrouterShell
            case "openrouter:subagent": .openrouterSubagent
            case "openrouter:tool_search": .openrouterToolSearch
            case "openrouter:web_fetch": .openrouterWebFetch
            case "openrouter:web_search": .openrouterWebSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openrouterAdvisor: "openrouter:advisor"
        case .openrouterApplyPatch: "openrouter:apply_patch"
        case .openrouterBash: "openrouter:bash"
        case .openrouterDatetime: "openrouter:datetime"
        case .openrouterFusion: "openrouter:fusion"
        case .openrouterImageGeneration: "openrouter:image_generation"
        case .openrouterMcp: "openrouter:mcp"
        case .openrouterExperimentalSearchModels: "openrouter:experimental__search_models"
        case .openrouterShell: "openrouter:shell"
        case .openrouterSubagent: "openrouter:subagent"
        case .openrouterToolSearch: "openrouter:tool_search"
        case .openrouterWebFetch: "openrouter:web_fetch"
        case .openrouterWebSearch: "openrouter:web_search"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Workspaces.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyTagPolicy: Hashable, Sendable, JSON.Coded {
        public var isAdminDefinedKeysOnly: Bool
        public var isTagsRequiredOnNewKeys: Bool
        public var requiredTagKeys: [String]

        public init(isAdminDefinedKeysOnly: Bool, isTagsRequiredOnNewKeys: Bool, requiredTagKeys: [String]) {
            self.isAdminDefinedKeysOnly = isAdminDefinedKeysOnly
            self.isTagsRequiredOnNewKeys = isTagsRequiredOnNewKeys
            self.requiredTagKeys = requiredTagKeys
        }
    }
}

extension OpenRouterContracts3.Workspaces.Request.Update {
    public enum DisabledServerTools: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openrouterAdvisor
        case openrouterApplyPatch
        case openrouterBash
        case openrouterDatetime
        case openrouterFusion
        case openrouterImageGeneration
        case openrouterMcp
        case openrouterExperimentalSearchModels
        case openrouterShell
        case openrouterSubagent
        case openrouterToolSearch
        case openrouterWebFetch
        case openrouterWebSearch
        case other(String)
    }
}
