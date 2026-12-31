public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechGenerationJobResponse: Hashable, Sendable, JSON.Coded {
        public var generationId: String
        public var id: String
        public var pollingUrl: String
        public var status: OpenRouter.SpeechGenerationJobResponse.Status
        public var error: String?
        public var expiresAt: Int64?
        public var mediaType: String?
        public var url: String?
        public var usage: OpenRouter.SpeechGenerationUsage?

        public init(
            generationId: String,
            id: String,
            pollingUrl: String,
            status: OpenRouter.SpeechGenerationJobResponse.Status,
            error: String? = nil,
            expiresAt: Int64? = nil,
            mediaType: String? = nil,
            url: String? = nil,
            usage: OpenRouter.SpeechGenerationUsage? = nil
        ) {
            self.generationId = generationId
            self.id = id
            self.pollingUrl = pollingUrl
            self.status = status
            self.error = error
            self.expiresAt = expiresAt
            self.mediaType = mediaType
            self.url = url
            self.usage = usage
        }
    }
}

extension OpenRouter.SpeechGenerationJobResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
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
        case .other(let value): value
        }
    }
}

extension OpenRouter.SpeechGenerationJobResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case other(String)
    }
}
