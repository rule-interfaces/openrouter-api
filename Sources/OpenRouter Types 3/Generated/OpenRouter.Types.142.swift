public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum ApplyPatchCallOperation: Hashable, Sendable, JSON.Coded {
        indirect case applyPatchCreateFileOperation(OpenRouter.ApplyPatchCreateFileOperation)
        indirect case applyPatchUpdateFileOperation(OpenRouter.ApplyPatchUpdateFileOperation)
        indirect case applyPatchDeleteFileOperation(OpenRouter.ApplyPatchDeleteFileOperation)
        case other(JSON)
    }
}

extension OpenRouter.ApplyPatchCallOperation {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") { return .applyPatchCreateFileOperation(try OpenRouter.ApplyPatchCreateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_file") { return .applyPatchUpdateFileOperation(try OpenRouter.ApplyPatchUpdateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delete_file") { return .applyPatchDeleteFileOperation(try OpenRouter.ApplyPatchDeleteFileOperation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .applyPatchCreateFileOperation(let value): try OpenRouter.ApplyPatchCreateFileOperation.coder.json(value)
                case .applyPatchUpdateFileOperation(let value): try OpenRouter.ApplyPatchUpdateFileOperation.coder.json(value)
                case .applyPatchDeleteFileOperation(let value): try OpenRouter.ApplyPatchDeleteFileOperation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
