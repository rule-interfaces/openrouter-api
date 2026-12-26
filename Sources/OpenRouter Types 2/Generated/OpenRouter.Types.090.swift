public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputImageGenerationCallItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: OpenRouter.OutputImageGenerationCallItem.Status
        public let type: OpenRouter.OutputImageGenerationCallItem.TypeValue
        public var result: String?
        public var prompt: String?

        public init(id: String, status: OpenRouter.OutputImageGenerationCallItem.Status, result: String? = nil, prompt: String? = nil) {
            self.id = id
            self.status = status
            self.result = result
            self.prompt = prompt
            self.type = .imageGenerationCall
        }

        private init(id: String, status: OpenRouter.OutputImageGenerationCallItem.Status, type: OpenRouter.OutputImageGenerationCallItem.TypeValue, result: String?, prompt: String?) {
            self.id = id
            self.status = status
            self.type = type
            self.result = result
            self.prompt = prompt
        }
    }
}

extension OpenRouter.OutputImageGenerationCallItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "generating": .generating
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .generating: "generating"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputImageGenerationCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputImageGenerationCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case generating
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputImageGenerationCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGenerationCall = "image_generation_call"
    }
}
