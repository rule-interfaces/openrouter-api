public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchDeleteFileOperation: Hashable, Sendable, JSON.Coded {
        public var path: String
        public let type: OpenRouter.ApplyPatchDeleteFileOperation.TypeValue

        public init(path: String) {
            self.path = path
            self.type = .deleteFile
        }

        private init(path: String, type: OpenRouter.ApplyPatchDeleteFileOperation.TypeValue) {
            self.path = path
            self.type = type
        }
    }
}

extension OpenRouter.ApplyPatchDeleteFileOperation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchDeleteFileOperation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteFile = "delete_file"
    }
}
