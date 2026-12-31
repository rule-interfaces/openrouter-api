import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputImageGenerationServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputImageGenerationServerToolItem.Status
        public let type: OpenRouter.OutputImageGenerationServerToolItem.TypeValue
        public var error: String?
        public var id: String?
        @Named("imageB64")
        public var imageB64: String?
        @Named("imageUrl")
        public var imageUrl: String?
        public var prompt: String?
        public var result: String?
        @Named("revisedPrompt")
        public var revisedPrompt: String?

        public init(
            status: OpenRouter.OutputImageGenerationServerToolItem.Status,
            error: String? = nil,
            id: String? = nil,
            imageB64: String? = nil,
            imageUrl: String? = nil,
            prompt: String? = nil,
            result: String? = nil,
            revisedPrompt: String? = nil
        ) {
            self.status = status
            self.error = error
            self.id = id
            self.imageB64 = imageB64
            self.imageUrl = imageUrl
            self.prompt = prompt
            self.result = result
            self.revisedPrompt = revisedPrompt
            self.type = .openrouterImageGeneration
        }

        private init(
            status: OpenRouter.OutputImageGenerationServerToolItem.Status,
            type: OpenRouter.OutputImageGenerationServerToolItem.TypeValue,
            error: String?,
            id: String?,
            imageB64: String?,
            imageUrl: String?,
            prompt: String?,
            result: String?,
            revisedPrompt: String?
        ) {
            self.status = status
            self.type = type
            self.error = error
            self.id = id
            self.imageB64 = imageB64
            self.imageUrl = imageUrl
            self.prompt = prompt
            self.result = result
            self.revisedPrompt = revisedPrompt
        }
    }
}

extension OpenRouter.OutputImageGenerationServerToolItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputImageGenerationServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputImageGenerationServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputImageGenerationServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterImageGeneration = "openrouter:image_generation"
    }
}
