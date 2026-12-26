public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let execution: OpenRouter.VideoMetadataCallItem.Execution
        public let type: OpenRouter.VideoMetadataCallItem.TypeValue
        public var id: String?
        public var videoId: String?
        @Rest
        public var additional: [String: JSON]

        public init(callId: String, id: String? = nil, videoId: String? = nil, additional: [String: JSON] = [:]) {
            self.callId = callId
            self.id = id
            self.videoId = videoId
            self.additional = additional
            self.execution = .client
            self.type = .videoMetadataCall
        }

        private init(
            callId: String,
            execution: OpenRouter.VideoMetadataCallItem.Execution,
            type: OpenRouter.VideoMetadataCallItem.TypeValue,
            id: String?,
            videoId: String?,
            additional: [String: JSON]
        ) {
            self.callId = callId
            self.execution = execution
            self.type = type
            self.id = id
            self.videoId = videoId
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoMetadataCallItem.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.VideoMetadataCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.VideoMetadataCallItem {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.VideoMetadataCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCall = "video_metadata_call"
    }
}
