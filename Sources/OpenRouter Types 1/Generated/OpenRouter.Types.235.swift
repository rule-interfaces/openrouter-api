public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContentFile: Hashable, Sendable, JSON.Coded {
        public var file: OpenRouter.ChatContentFile.File
        public let type: OpenRouter.ChatContentFile.TypeValue

        public init(file: OpenRouter.ChatContentFile.File) {
            self.file = file
            self.type = .file
        }

        private init(file: OpenRouter.ChatContentFile.File, type: OpenRouter.ChatContentFile.TypeValue) {
            self.file = file
            self.type = type
        }
    }
}

extension OpenRouter.ChatContentFile.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatContentFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var fileData: String?
        public var fileId: String?
        public var filename: String?

        public init(fileData: String? = nil, fileId: String? = nil, filename: String? = nil) {
            self.fileData = fileData
            self.fileId = fileId
            self.filename = filename
        }
    }
}

extension OpenRouter.ChatContentFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
