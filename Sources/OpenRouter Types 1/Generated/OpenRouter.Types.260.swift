public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePath: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var index: Int64
        public let type: OpenRouter.FilePath.TypeValue

        public init(fileId: String, index: Int64) {
            self.fileId = fileId
            self.index = index
            self.type = .filePath
        }

        private init(fileId: String, index: Int64, type: OpenRouter.FilePath.TypeValue) {
            self.fileId = fileId
            self.index = index
            self.type = type
        }
    }
}

extension OpenRouter.FilePath.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FilePath {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePath = "file_path"
    }
}
