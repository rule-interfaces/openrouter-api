public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechInputReferenceAudioInput: Hashable, Sendable, JSON.Coded {
        public var data: String?
        public var format: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(data: String? = nil, format: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.data = data
            self.format = format
            self.url = url
        }
    }
}
