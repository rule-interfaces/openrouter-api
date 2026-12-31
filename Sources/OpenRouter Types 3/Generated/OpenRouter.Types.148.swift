public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemVideoReadCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public let type: OpenRouter.OutputItemVideoReadCall.TypeValue
        public var compression: Double?
        public var endSeconds: Double?
        public var execution: String?
        public var frames: OpenRouter.VideoReadFrames?
        public var modalities: [String]?
        public var startSeconds: Double?
        public var status: OpenRouter.OutputItemVideoReadCall.Status?
        public var videoId: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            callId: String,
            id: String,
            compression: Double? = nil,
            endSeconds: Double? = nil,
            execution: String? = nil,
            frames: OpenRouter.VideoReadFrames? = nil,
            modalities: [String]? = nil,
            startSeconds: Double? = nil,
            status: OpenRouter.OutputItemVideoReadCall.Status? = nil,
            videoId: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.callId = callId
            self.id = id
            self.compression = compression
            self.endSeconds = endSeconds
            self.execution = execution
            self.frames = frames
            self.modalities = modalities
            self.startSeconds = startSeconds
            self.status = status
            self.videoId = videoId
            self.additional = additional
            self.type = .videoReadCall
        }

        private init(
            callId: String,
            id: String,
            type: OpenRouter.OutputItemVideoReadCall.TypeValue,
            compression: Double?,
            endSeconds: Double?,
            execution: String?,
            frames: OpenRouter.VideoReadFrames?,
            modalities: [String]?,
            startSeconds: Double?,
            status: OpenRouter.OutputItemVideoReadCall.Status?,
            videoId: String?,
            additional: [String: JSON]
        ) {
            self.callId = callId
            self.id = id
            self.type = type
            self.compression = compression
            self.endSeconds = endSeconds
            self.execution = execution
            self.frames = frames
            self.modalities = modalities
            self.startSeconds = startSeconds
            self.status = status
            self.videoId = videoId
            self.additional = additional
        }
    }
}

extension OpenRouter.OutputItemVideoReadCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputItemVideoReadCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemVideoReadCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputItemVideoReadCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCall = "video_read_call"
    }
}
