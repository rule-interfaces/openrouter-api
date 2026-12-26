public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    public enum SpeechInputReference: Hashable, Sendable, JSON.Coded {
        indirect case speechInputReferenceAudio(OpenRouter.SpeechInputReferenceAudio)
        indirect case speechInputReferenceText(OpenRouter.SpeechInputReferenceText)
        indirect case speechInputReferenceImage(OpenRouter.SpeechInputReferenceImage)
        indirect case speechInputReferenceVideo(OpenRouter.SpeechInputReferenceVideo)
        case other(JSON)
    }
}

extension OpenRouter.SpeechInputReference {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_audio") { return .speechInputReferenceAudio(try OpenRouter.SpeechInputReferenceAudio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .speechInputReferenceText(try OpenRouter.SpeechInputReferenceText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .speechInputReferenceImage(try OpenRouter.SpeechInputReferenceImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_url") { return .speechInputReferenceVideo(try OpenRouter.SpeechInputReferenceVideo.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .speechInputReferenceAudio(let value): try OpenRouter.SpeechInputReferenceAudio.coder.json(value)
                case .speechInputReferenceText(let value): try OpenRouter.SpeechInputReferenceText.coder.json(value)
                case .speechInputReferenceImage(let value): try OpenRouter.SpeechInputReferenceImage.coder.json(value)
                case .speechInputReferenceVideo(let value): try OpenRouter.SpeechInputReferenceVideo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
