public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadFrames: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var crop: OpenRouter.VideoReadFrames.Crop?
        public var size: OpenRouter.VideoReadFrames.Size?
        @Rest
        public var additional: [String: JSON]

        public init(fps: Double, crop: OpenRouter.VideoReadFrames.Crop? = nil, size: OpenRouter.VideoReadFrames.Size? = nil, additional: [String: JSON] = [:]) {
            self.fps = fps
            self.crop = crop
            self.size = size
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoReadFrames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crop: Hashable, Sendable, JSON.Coded {
        public var height: Double
        public var width: Double
        public var x: Double
        public var y: Double
        @Rest
        public var additional: [String: JSON]

        public init(height: Double, width: Double, x: Double, y: Double, additional: [String: JSON] = [:]) {
            self.height = height
            self.width = width
            self.x = x
            self.y = y
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoReadFrames {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Size: Hashable, Sendable, JSON.Coded {
        public var height: Double
        public var width: Double
        @Rest
        public var additional: [String: JSON]

        public init(height: Double, width: Double, additional: [String: JSON] = [:]) {
            self.height = height
            self.width = width
            self.additional = additional
        }
    }
}
