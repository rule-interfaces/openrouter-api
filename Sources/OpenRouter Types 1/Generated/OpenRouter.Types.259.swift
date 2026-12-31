public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCitation: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var filename: String
        public var index: Int64
        public let type: OpenRouter.FileCitation.TypeValue

        public init(fileId: String, filename: String, index: Int64) {
            self.fileId = fileId
            self.filename = filename
            self.index = index
            self.type = .fileCitation
        }

        private init(fileId: String, filename: String, index: Int64, type: OpenRouter.FileCitation.TypeValue) {
            self.fileId = fileId
            self.filename = filename
            self.index = index
            self.type = type
        }
    }
}

extension OpenRouter.FileCitation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FileCitation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCitation = "file_citation"
    }
}
