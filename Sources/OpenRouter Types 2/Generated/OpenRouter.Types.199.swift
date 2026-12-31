public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadata: Hashable, Sendable, JSON.Coded {
        public var durationSeconds: Double
        public var hasAudio: Bool
        public var height: Double
        public var width: Double
        public var sourceFps: Double?
        @Rest
        public var additional: [String: JSON]

        public init(durationSeconds: Double, hasAudio: Bool, height: Double, width: Double, sourceFps: Double? = nil, additional: [String: JSON] = [:]) {
            self.durationSeconds = durationSeconds
            self.hasAudio = hasAudio
            self.height = height
            self.width = width
            self.sourceFps = sourceFps
            self.additional = additional
        }
    }
}
