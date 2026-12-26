public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationJobResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var pollingUrl: String
        public var status: OpenRouter.ImageGenerationJobResponse.Status
        public var error: String?
        public var expiresAt: Int64?
        public var generationId: String?
        public var urls: [String]?
        public var usage: OpenRouter.ImageGenerationUsage?

        public init(
            id: String,
            pollingUrl: String,
            status: OpenRouter.ImageGenerationJobResponse.Status,
            error: String? = nil,
            expiresAt: Int64? = nil,
            generationId: String? = nil,
            urls: [String]? = nil,
            usage: OpenRouter.ImageGenerationUsage? = nil
        ) {
            self.id = id
            self.pollingUrl = pollingUrl
            self.status = status
            self.error = error
            self.expiresAt = expiresAt
            self.generationId = generationId
            self.urls = urls
            self.usage = usage
        }
    }
}

extension OpenRouter.ImageGenerationJobResponse.Status {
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

extension OpenRouter.ImageGenerationJobResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case other(String)
    }
}
