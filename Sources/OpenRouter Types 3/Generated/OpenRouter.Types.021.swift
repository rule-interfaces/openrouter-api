public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartInputVideo: Hashable, Sendable, JSON.Coded {
        public var inputVideo: OpenRouter.MultimodalMedia
        public let type: OpenRouter.ContentPartInputVideo.TypeValue

        public init(inputVideo: OpenRouter.MultimodalMedia) {
            self.inputVideo = inputVideo
            self.type = .inputVideo
        }

        private init(inputVideo: OpenRouter.MultimodalMedia, type: OpenRouter.ContentPartInputVideo.TypeValue) {
            self.inputVideo = inputVideo
            self.type = type
        }
    }
}

extension OpenRouter.ContentPartInputVideo.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartInputVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideo = "input_video"
    }
}
