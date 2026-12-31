public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechInputReferenceImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.SpeechInputReferenceImageInput
        public let type: OpenRouter.SpeechInputReferenceImage.TypeValue

        public init(imageUrl: OpenRouter.SpeechInputReferenceImageInput) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: OpenRouter.SpeechInputReferenceImageInput, type: OpenRouter.SpeechInputReferenceImage.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouter.SpeechInputReferenceImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputReferenceImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
