public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterFileOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.CodeInterpreterFileOutput.TypeValue
        public var downloadUrl: String?
        public var errorCode: String?
        public var expiresAt: String?
        public var filename: String?
        public var id: String?
        public var mediaType: String?
        public var sha256: String?
        public var sizeBytes: Int64?
        public var status: String?

        public init(
            downloadUrl: String? = nil,
            errorCode: String? = nil,
            expiresAt: String? = nil,
            filename: String? = nil,
            id: String? = nil,
            mediaType: String? = nil,
            sha256: String? = nil,
            sizeBytes: Int64? = nil,
            status: String? = nil
        ) {
            self.downloadUrl = downloadUrl
            self.errorCode = errorCode
            self.expiresAt = expiresAt
            self.filename = filename
            self.id = id
            self.mediaType = mediaType
            self.sha256 = sha256
            self.sizeBytes = sizeBytes
            self.status = status
            self.type = .file
        }

        private init(
            type: OpenRouter.CodeInterpreterFileOutput.TypeValue,
            downloadUrl: String?,
            errorCode: String?,
            expiresAt: String?,
            filename: String?,
            id: String?,
            mediaType: String?,
            sha256: String?,
            sizeBytes: Int64?,
            status: String?
        ) {
            self.type = type
            self.downloadUrl = downloadUrl
            self.errorCode = errorCode
            self.expiresAt = expiresAt
            self.filename = filename
            self.id = id
            self.mediaType = mediaType
            self.sha256 = sha256
            self.sizeBytes = sizeBytes
            self.status = status
        }
    }
}

extension OpenRouter.CodeInterpreterFileOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.CodeInterpreterFileOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
