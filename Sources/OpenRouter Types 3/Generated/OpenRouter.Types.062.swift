public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWorkspaceResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.CreateWorkspaceResponse.Data

        public init(data: OpenRouter.CreateWorkspaceResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.CreateWorkspaceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var defaultGuardrailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var slug: String
        public var apiKeyTagPolicy: OpenRouter.WorkspaceApiKeyTagPolicy?
        public var createdBy: String?
        public var defaultImageModel: String?
        public var defaultProviderSort: String?
        public var defaultTextModel: String?
        public var description: String?
        public var disabledServerTools: [String]?
        public var includeByokInBudgets: Bool?
        public var ioLoggingApiKeyIds: [Int64]?
        public var ioLoggingSamplingRate: Double?
        public var isDataDiscountLoggingEnabled: Bool?
        public var isObservabilityBroadcastEnabled: Bool?
        public var isObservabilityIoLoggingEnabled: Bool?
        public var shadowApiKeyHash: String?
        public var updatedAt: String?

        public init(
            createdAt: String,
            defaultGuardrailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            slug: String,
            apiKeyTagPolicy: OpenRouter.WorkspaceApiKeyTagPolicy? = nil,
            createdBy: String? = nil,
            defaultImageModel: String? = nil,
            defaultProviderSort: String? = nil,
            defaultTextModel: String? = nil,
            description: String? = nil,
            disabledServerTools: [String]? = nil,
            includeByokInBudgets: Bool? = nil,
            ioLoggingApiKeyIds: [Int64]? = nil,
            ioLoggingSamplingRate: Double? = nil,
            isDataDiscountLoggingEnabled: Bool? = nil,
            isObservabilityBroadcastEnabled: Bool? = nil,
            isObservabilityIoLoggingEnabled: Bool? = nil,
            shadowApiKeyHash: String? = nil,
            updatedAt: String? = nil
        ) {
            self.createdAt = createdAt
            self.defaultGuardrailId = defaultGuardrailId
            self.id = id
            self.name = name
            self.slug = slug
            self.apiKeyTagPolicy = apiKeyTagPolicy
            self.createdBy = createdBy
            self.defaultImageModel = defaultImageModel
            self.defaultProviderSort = defaultProviderSort
            self.defaultTextModel = defaultTextModel
            self.description = description
            self.disabledServerTools = disabledServerTools
            self.includeByokInBudgets = includeByokInBudgets
            self.ioLoggingApiKeyIds = ioLoggingApiKeyIds
            self.ioLoggingSamplingRate = ioLoggingSamplingRate
            self.isDataDiscountLoggingEnabled = isDataDiscountLoggingEnabled
            self.isObservabilityBroadcastEnabled = isObservabilityBroadcastEnabled
            self.isObservabilityIoLoggingEnabled = isObservabilityIoLoggingEnabled
            self.shadowApiKeyHash = shadowApiKeyHash
            self.updatedAt = updatedAt
        }
    }
}
