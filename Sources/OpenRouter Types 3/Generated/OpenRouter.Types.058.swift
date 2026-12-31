public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum InputReference: Hashable, Sendable, JSON.Coded {
        indirect case contentPartImage(OpenRouter.ContentPartImage)
        indirect case contentPartAudio(OpenRouter.ContentPartAudio)
        indirect case contentPartVideo(OpenRouter.ContentPartVideo)
        case other(JSON)
    }
}

extension OpenRouter.InputReference {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_url") { return .contentPartImage(try OpenRouter.ContentPartImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio_url") { return .contentPartAudio(try OpenRouter.ContentPartAudio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_url") { return .contentPartVideo(try OpenRouter.ContentPartVideo.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contentPartImage(let value): try OpenRouter.ContentPartImage.coder.json(value)
                case .contentPartAudio(let value): try OpenRouter.ContentPartAudio.coder.json(value)
                case .contentPartVideo(let value): try OpenRouter.ContentPartVideo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
