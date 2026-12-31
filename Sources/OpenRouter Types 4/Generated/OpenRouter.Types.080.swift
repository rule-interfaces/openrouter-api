public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var endSeconds: Double
        public let execution: OpenRouter.VideoReadCallItem.Execution
        public var modalities: [OpenRouter.VideoReadCallItem.Modalities]
        public var startSeconds: Double
        public var status: OpenRouter.VideoReadCallItem.Status
        public let type: OpenRouter.VideoReadCallItem.TypeValue
        public var compression: Double?
        public var frames: OpenRouter.VideoReadFrames?
        public var id: String?
        public var videoId: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            callId: String,
            endSeconds: Double,
            modalities: [OpenRouter.VideoReadCallItem.Modalities],
            startSeconds: Double,
            status: OpenRouter.VideoReadCallItem.Status,
            compression: Double? = nil,
            frames: OpenRouter.VideoReadFrames? = nil,
            id: String? = nil,
            videoId: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.callId = callId
            self.endSeconds = endSeconds
            self.modalities = modalities
            self.startSeconds = startSeconds
            self.status = status
            self.compression = compression
            self.frames = frames
            self.id = id
            self.videoId = videoId
            self.additional = additional
            self.execution = .client
            self.type = .videoReadCall
        }

        private init(
            callId: String,
            endSeconds: Double,
            execution: OpenRouter.VideoReadCallItem.Execution,
            modalities: [OpenRouter.VideoReadCallItem.Modalities],
            startSeconds: Double,
            status: OpenRouter.VideoReadCallItem.Status,
            type: OpenRouter.VideoReadCallItem.TypeValue,
            compression: Double?,
            frames: OpenRouter.VideoReadFrames?,
            id: String?,
            videoId: String?,
            additional: [String: JSON]
        ) {
            self.callId = callId
            self.endSeconds = endSeconds
            self.execution = execution
            self.modalities = modalities
            self.startSeconds = startSeconds
            self.status = status
            self.type = type
            self.compression = compression
            self.frames = frames
            self.id = id
            self.videoId = videoId
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoReadCallItem.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.VideoReadCallItem.Modalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "frames": .frames
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .frames: "frames"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoReadCallItem.Status {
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

extension OpenRouter.VideoReadCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.VideoReadCallItem {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.VideoReadCallItem {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frames
        case audio
        case other(String)
    }
}

extension OpenRouter.VideoReadCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.VideoReadCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCall = "video_read_call"
    }
}
