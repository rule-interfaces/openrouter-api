public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum OpenAIResponsesAnnotation: Hashable, Sendable, JSON.Coded {
        indirect case fileCitation(OpenRouter.FileCitation)
        indirect case urlCitation(OpenRouter.URLCitation)
        indirect case filePath(OpenRouter.FilePath)
        case other(JSON)
    }
}

extension OpenRouter.OpenAIResponsesAnnotation {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("url_citation") { return .urlCitation(try OpenRouter.URLCitation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_citation") { return .fileCitation(try OpenRouter.FileCitation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_path") { return .filePath(try OpenRouter.FilePath.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileCitation(let value): try OpenRouter.FileCitation.coder.json(value)
                case .urlCitation(let value): try OpenRouter.URLCitation.coder.json(value)
                case .filePath(let value): try OpenRouter.FilePath.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
