public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartInputFile: Hashable, Sendable, JSON.Coded {
        public var inputFile: OpenRouter.MultimodalMedia
        public let type: OpenRouter.ContentPartInputFile.TypeValue

        public init(inputFile: OpenRouter.MultimodalMedia) {
            self.inputFile = inputFile
            self.type = .inputFile
        }

        private init(inputFile: OpenRouter.MultimodalMedia, type: OpenRouter.ContentPartInputFile.TypeValue) {
            self.inputFile = inputFile
            self.type = type
        }
    }
}

extension OpenRouter.ContentPartInputFile.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartInputFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputFile = "input_file"
    }
}
