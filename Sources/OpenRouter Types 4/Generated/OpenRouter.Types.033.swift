public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoGenerationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var pollingUrl: String
        public var status: OpenRouter.VideoGenerationResponse.Status
        public var error: String?
        public var expiresAt: Int64?
        public var generationId: String?
        public var progress: Double?
        public var statusDetail: OpenRouter.VideoGenerationResponse.StatusDetail?
        public var unsignedUrls: [String]?
        public var urls: [String]?
        public var usage: OpenRouter.VideoGenerationUsage?

        public init(
            id: String,
            pollingUrl: String,
            status: OpenRouter.VideoGenerationResponse.Status,
            error: String? = nil,
            expiresAt: Int64? = nil,
            generationId: String? = nil,
            progress: Double? = nil,
            statusDetail: OpenRouter.VideoGenerationResponse.StatusDetail? = nil,
            unsignedUrls: [String]? = nil,
            urls: [String]? = nil,
            usage: OpenRouter.VideoGenerationUsage? = nil
        ) {
            self.id = id
            self.pollingUrl = pollingUrl
            self.status = status
            self.error = error
            self.expiresAt = expiresAt
            self.generationId = generationId
            self.progress = progress
            self.statusDetail = statusDetail
            self.unsignedUrls = unsignedUrls
            self.urls = urls
            self.usage = usage
        }
    }
}

extension OpenRouter.VideoGenerationResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoGenerationResponse.StatusDetail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "submitting": .submitting
            case "queued_at_provider": .queuedAtProvider
            case "generating": .generating
            case "finalizing": .finalizing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submitting: "submitting"
        case .queuedAtProvider: "queued_at_provider"
        case .generating: "generating"
        case .finalizing: "finalizing"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoGenerationResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case cancelled
        case expired
        case other(String)
    }
}

extension OpenRouter.VideoGenerationResponse {
    public enum StatusDetail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitting
        case queuedAtProvider
        case generating
        case finalizing
        case other(String)
    }
}
