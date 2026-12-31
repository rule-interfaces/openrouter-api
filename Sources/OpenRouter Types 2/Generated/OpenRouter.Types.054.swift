import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIFile: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.OpenAIFile.Shape
        public var bytes: Int64
        public var createdAt: Int64
        public var filename: String
        public var id: String
        public let object: OpenRouter.OpenAIFile.Object
        public var purpose: OpenRouter.OpenAIFile.Purpose
        public let status: OpenRouter.OpenAIFile.Status

        public init(bytes: Int64, createdAt: Int64, filename: String, id: String, purpose: OpenRouter.OpenAIFile.Purpose) {
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.id = id
            self.purpose = purpose
            self.shape = .openai
            self.object = .file
            self.status = .processed
        }

        private init(
            shape: OpenRouter.OpenAIFile.Shape,
            bytes: Int64,
            createdAt: Int64,
            filename: String,
            id: String,
            object: OpenRouter.OpenAIFile.Object,
            purpose: OpenRouter.OpenAIFile.Purpose,
            status: OpenRouter.OpenAIFile.Status
        ) {
            self.shape = shape
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.id = id
            self.object = object
            self.purpose = purpose
            self.status = status
        }
    }
}

extension OpenRouter.OpenAIFile.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIFile.Object {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIFile.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assistants": .assistants
            case "batch": .batch
            case "fine-tune": .fineTune
            case "vision": .vision
            case "user_data": .userData
            case "evals": .evals
            case "assistants_output": .assistantsOutput
            case "batch_output": .batchOutput
            case "fine-tune-results": .fineTuneResults
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assistants: "assistants"
        case .batch: "batch"
        case .fineTune: "fine-tune"
        case .vision: "vision"
        case .userData: "user_data"
        case .evals: "evals"
        case .assistantsOutput: "assistants_output"
        case .batchOutput: "batch_output"
        case .fineTuneResults: "fine-tune-results"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenAIFile.Status {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIFile {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openai
    }
}

extension OpenRouter.OpenAIFile {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension OpenRouter.OpenAIFile {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assistants
        case batch
        case fineTune
        case vision
        case userData
        case evals
        case assistantsOutput
        case batchOutput
        case fineTuneResults
        case other(String)
    }
}

extension OpenRouter.OpenAIFile {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case processed
    }
}
