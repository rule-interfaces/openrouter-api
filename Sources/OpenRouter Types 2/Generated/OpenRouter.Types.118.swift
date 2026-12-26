public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputFile: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.InputFile.TypeValue
        public var fileData: String?
        public var fileId: String?
        public var fileUrl: String?
        public var filename: String?

        public init(fileData: String? = nil, fileId: String? = nil, fileUrl: String? = nil, filename: String? = nil) {
            self.fileData = fileData
            self.fileId = fileId
            self.fileUrl = fileUrl
            self.filename = filename
            self.type = .inputFile
        }

        private init(type: OpenRouter.InputFile.TypeValue, fileData: String?, fileId: String?, fileUrl: String?, filename: String?) {
            self.type = type
            self.fileData = fileData
            self.fileId = fileId
            self.fileUrl = fileUrl
            self.filename = filename
        }
    }
}

extension OpenRouter.InputFile.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.InputFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputFile = "input_file"
    }
}
