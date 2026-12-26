public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointCheck: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var passed: Bool
        public var actualModel: String?
        public var reason: OpenRouter.PrivateEndpointCheck.Reason?
        public var upstreamMessage: String?
        public var upstreamStatus: Int64?

        public init(name: String, passed: Bool, actualModel: String? = nil, reason: OpenRouter.PrivateEndpointCheck.Reason? = nil, upstreamMessage: String? = nil, upstreamStatus: Int64? = nil) {
            self.name = name
            self.passed = passed
            self.actualModel = actualModel
            self.reason = reason
            self.upstreamMessage = upstreamMessage
            self.upstreamStatus = upstreamStatus
        }
    }
}

extension OpenRouter.PrivateEndpointCheck.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "database_error": .databaseError
            case "endpoint_limit_reached": .endpointLimitReached
            case "invalid_base_url": .invalidBaseUrl
            case "model_not_found": .modelNotFound
            case "provider_not_found": .providerNotFound
            case "endpoint_not_found": .endpointNotFound
            case "workspace_not_found": .workspaceNotFound
            case "no_byok_key": .noByokKey
            case "key_decryption_failed": .keyDecryptionFailed
            case "upstream_error": .upstreamError
            case "invalid_response": .invalidResponse
            case "invalid_stream": .invalidStream
            case "missing_usage": .missingUsage
            case "model_mismatch": .modelMismatch
            case "not_validated": .notValidated
            case "validation_stale": .validationStale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .databaseError: "database_error"
        case .endpointLimitReached: "endpoint_limit_reached"
        case .invalidBaseUrl: "invalid_base_url"
        case .modelNotFound: "model_not_found"
        case .providerNotFound: "provider_not_found"
        case .endpointNotFound: "endpoint_not_found"
        case .workspaceNotFound: "workspace_not_found"
        case .noByokKey: "no_byok_key"
        case .keyDecryptionFailed: "key_decryption_failed"
        case .upstreamError: "upstream_error"
        case .invalidResponse: "invalid_response"
        case .invalidStream: "invalid_stream"
        case .missingUsage: "missing_usage"
        case .modelMismatch: "model_mismatch"
        case .notValidated: "not_validated"
        case .validationStale: "validation_stale"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PrivateEndpointCheck {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case databaseError
        case endpointLimitReached
        case invalidBaseUrl
        case modelNotFound
        case providerNotFound
        case endpointNotFound
        case workspaceNotFound
        case noByokKey
        case keyDecryptionFailed
        case upstreamError
        case invalidResponse
        case invalidStream
        case missingUsage
        case modelMismatch
        case notValidated
        case validationStale
        case other(String)
    }
}
