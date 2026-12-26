public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchUpdateFileOperation: Hashable, Sendable, JSON.Coded {
        public var diff: String
        public var path: String
        public let type: OpenRouter.ApplyPatchUpdateFileOperation.TypeValue

        public init(diff: String, path: String) {
            self.diff = diff
            self.path = path
            self.type = .updateFile
        }

        private init(diff: String, path: String, type: OpenRouter.ApplyPatchUpdateFileOperation.TypeValue) {
            self.diff = diff
            self.path = path
            self.type = type
        }
    }
}

extension OpenRouter.ApplyPatchUpdateFileOperation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchUpdateFileOperation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateFile = "update_file"
    }
}
