public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationLayer: Hashable, Sendable, JSON.Coded {
        public var zIndex: Int64
        public var background: OpenRouter.ImageGenerationLayer.Background?
        public var boundingBox: OpenRouter.ImageGenerationLayerBoundingBox?
        public var description: String?
        public var name: String?
        public var textRecognition: OpenRouter.ImageGenerationLayerTextRecognition?

        public init(
            zIndex: Int64,
            background: OpenRouter.ImageGenerationLayer.Background? = nil,
            boundingBox: OpenRouter.ImageGenerationLayerBoundingBox? = nil,
            description: String? = nil,
            name: String? = nil,
            textRecognition: OpenRouter.ImageGenerationLayerTextRecognition? = nil
        ) {
            self.zIndex = zIndex
            self.background = background
            self.boundingBox = boundingBox
            self.description = description
            self.name = name
            self.textRecognition = textRecognition
        }
    }
}

extension OpenRouter.ImageGenerationLayer.Background {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opaque": .opaque
            case "transparent": .transparent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opaque: "opaque"
        case .transparent: "transparent"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenerationLayer {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opaque
        case transparent
        case other(String)
    }
}
