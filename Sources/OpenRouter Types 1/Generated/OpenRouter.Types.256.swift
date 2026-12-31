public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCreateFileOperation: Hashable, Sendable, JSON.Coded {
        public var diff: String
        public var path: String
        public let type: OpenRouter.ApplyPatchCreateFileOperation.TypeValue

        public init(diff: String, path: String) {
            self.diff = diff
            self.path = path
            self.type = .createFile
        }

        private init(diff: String, path: String, type: OpenRouter.ApplyPatchCreateFileOperation.TypeValue) {
            self.diff = diff
            self.path = path
            self.type = type
        }
    }
}

extension OpenRouter.ApplyPatchCreateFileOperation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchCreateFileOperation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createFile = "create_file"
    }
}
