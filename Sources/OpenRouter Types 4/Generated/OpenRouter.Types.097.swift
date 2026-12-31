public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    public enum ChatContentItems: Hashable, Sendable, JSON.Coded {
        indirect case chatContentText(OpenRouter.ChatContentText)
        indirect case chatContentImage(OpenRouter.ChatContentImage)
        indirect case chatContentAudio(OpenRouter.ChatContentAudio)
        indirect case legacyChatContentVideo(OpenRouter.LegacyChatContentVideo)
        indirect case chatContentVideo(OpenRouter.ChatContentVideo)
        indirect case chatContentFile(OpenRouter.ChatContentFile)
        case other(JSON)
    }
}

extension OpenRouter.ChatContentItems {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .chatContentText(try OpenRouter.ChatContentText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .chatContentImage(try OpenRouter.ChatContentImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .chatContentAudio(try OpenRouter.ChatContentAudio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_video") { return .legacyChatContentVideo(try OpenRouter.LegacyChatContentVideo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video_url") { return .chatContentVideo(try OpenRouter.ChatContentVideo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .chatContentFile(try OpenRouter.ChatContentFile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatContentText(let value): try OpenRouter.ChatContentText.coder.json(value)
                case .chatContentImage(let value): try OpenRouter.ChatContentImage.coder.json(value)
                case .chatContentAudio(let value): try OpenRouter.ChatContentAudio.coder.json(value)
                case .legacyChatContentVideo(let value): try OpenRouter.LegacyChatContentVideo.coder.json(value)
                case .chatContentVideo(let value): try OpenRouter.ChatContentVideo.coder.json(value)
                case .chatContentFile(let value): try OpenRouter.ChatContentFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
