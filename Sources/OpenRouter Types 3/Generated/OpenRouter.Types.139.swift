public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationLayerTextRecognition: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var lines: [OpenRouter.ImageGenerationLayerTextRecognition.Lines]?

        public init(text: String, lines: [OpenRouter.ImageGenerationLayerTextRecognition.Lines]? = nil) {
            self.text = text
            self.lines = lines
        }
    }
}

extension OpenRouter.ImageGenerationLayerTextRecognition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var runs: [OpenRouter.ImageGenerationLayerTextRun]
        public var boundingBox: OpenRouter.ImageGenerationLayerBoundingBox?

        public init(runs: [OpenRouter.ImageGenerationLayerTextRun], boundingBox: OpenRouter.ImageGenerationLayerBoundingBox? = nil) {
            self.runs = runs
            self.boundingBox = boundingBox
        }
    }
}
