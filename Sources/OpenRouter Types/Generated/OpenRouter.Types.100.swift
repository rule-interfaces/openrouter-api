public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchImageGenerationImage: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var imageEditDetails: [OpenRouter.ImageEditDetail]?
        public var layer: OpenRouter.ImageGenerationLayer?
        public var mediaType: String?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, imageEditDetails: [OpenRouter.ImageEditDetail]? = nil, layer: OpenRouter.ImageGenerationLayer? = nil, mediaType: String? = nil) {
            self.url = url
            self.imageEditDetails = imageEditDetails
            self.layer = layer
            self.mediaType = mediaType
        }
    }
}
