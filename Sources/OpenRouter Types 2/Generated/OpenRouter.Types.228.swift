public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemVideoMetadataCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public let type: OpenRouter.OutputItemVideoMetadataCall.TypeValue
        public var execution: String?
        public var videoId: String?
        @Rest
        public var additional: [String: JSON]

        public init(callId: String, id: String, execution: String? = nil, videoId: String? = nil, additional: [String: JSON] = [:]) {
            self.callId = callId
            self.id = id
            self.execution = execution
            self.videoId = videoId
            self.additional = additional
            self.type = .videoMetadataCall
        }

        private init(callId: String, id: String, type: OpenRouter.OutputItemVideoMetadataCall.TypeValue, execution: String?, videoId: String?, additional: [String: JSON]) {
            self.callId = callId
            self.id = id
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.additional = additional
        }
    }
}

extension OpenRouter.OutputItemVideoMetadataCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemVideoMetadataCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCall = "video_metadata_call"
    }
}
