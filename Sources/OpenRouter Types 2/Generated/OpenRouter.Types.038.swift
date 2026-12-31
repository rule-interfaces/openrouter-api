public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STTInlineInputAudio: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: String

        public init(data: String, format: String) {
            self.data = data
            self.format = format
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STTUrlInputAudio: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var format: String?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, format: String? = nil) {
            self.url = url
            self.format = format
        }
    }
}
