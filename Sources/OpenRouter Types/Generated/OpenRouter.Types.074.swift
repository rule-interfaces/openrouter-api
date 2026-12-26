public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenResponsesErrorField: Hashable, Sendable, JSON.Coded {
        public var code: OpenRouter.OpenResponsesErrorField.Code
        public var message: String
        public var metadata: OpenRouter.OpenResponsesErrorMetadata?

        public init(code: OpenRouter.OpenResponsesErrorField.Code, message: String, metadata: OpenRouter.OpenResponsesErrorMetadata? = nil) {
            self.code = code
            self.message = message
            self.metadata = metadata
        }
    }
}

extension OpenRouter.OpenResponsesErrorField.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_error": .serverError
            case "rate_limit_exceeded": .rateLimitExceeded
            case "invalid_prompt": .invalidPrompt
            case "vector_store_timeout": .vectorStoreTimeout
            case "invalid_image": .invalidImage
            case "invalid_image_format": .invalidImageFormat
            case "invalid_base64_image": .invalidBase64Image
            case "invalid_image_url": .invalidImageUrl
            case "image_too_large": .imageTooLarge
            case "image_too_small": .imageTooSmall
            case "image_parse_error": .imageParseError
            case "image_content_policy_violation": .imageContentPolicyViolation
            case "invalid_image_mode": .invalidImageMode
            case "image_file_too_large": .imageFileTooLarge
            case "unsupported_image_media_type": .unsupportedImageMediaType
            case "empty_image_file": .emptyImageFile
            case "failed_to_download_image": .failedToDownloadImage
            case "image_file_not_found": .imageFileNotFound
            case "bio_policy": .bioPolicy
            case "cyber_policy": .cyberPolicy
            case "misalignment_policy_violation": .misalignmentPolicyViolation
            case "data_residency_mismatch": .dataResidencyMismatch
            case "flex_unavailable": .flexUnavailable
            case "permission_denied": .permissionDenied
            case "schema_enforcement_failed": .schemaEnforcementFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverError: "server_error"
        case .rateLimitExceeded: "rate_limit_exceeded"
        case .invalidPrompt: "invalid_prompt"
        case .vectorStoreTimeout: "vector_store_timeout"
        case .invalidImage: "invalid_image"
        case .invalidImageFormat: "invalid_image_format"
        case .invalidBase64Image: "invalid_base64_image"
        case .invalidImageUrl: "invalid_image_url"
        case .imageTooLarge: "image_too_large"
        case .imageTooSmall: "image_too_small"
        case .imageParseError: "image_parse_error"
        case .imageContentPolicyViolation: "image_content_policy_violation"
        case .invalidImageMode: "invalid_image_mode"
        case .imageFileTooLarge: "image_file_too_large"
        case .unsupportedImageMediaType: "unsupported_image_media_type"
        case .emptyImageFile: "empty_image_file"
        case .failedToDownloadImage: "failed_to_download_image"
        case .imageFileNotFound: "image_file_not_found"
        case .bioPolicy: "bio_policy"
        case .cyberPolicy: "cyber_policy"
        case .misalignmentPolicyViolation: "misalignment_policy_violation"
        case .dataResidencyMismatch: "data_residency_mismatch"
        case .flexUnavailable: "flex_unavailable"
        case .permissionDenied: "permission_denied"
        case .schemaEnforcementFailed: "schema_enforcement_failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenResponsesErrorField {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverError
        case rateLimitExceeded
        case invalidPrompt
        case vectorStoreTimeout
        case invalidImage
        case invalidImageFormat
        case invalidBase64Image
        case invalidImageUrl
        case imageTooLarge
        case imageTooSmall
        case imageParseError
        case imageContentPolicyViolation
        case invalidImageMode
        case imageFileTooLarge
        case unsupportedImageMediaType
        case emptyImageFile
        case failedToDownloadImage
        case imageFileNotFound
        case bioPolicy
        case cyberPolicy
        case misalignmentPolicyViolation
        case dataResidencyMismatch
        case flexUnavailable
        case permissionDenied
        case schemaEnforcementFailed
        case other(String)
    }
}
