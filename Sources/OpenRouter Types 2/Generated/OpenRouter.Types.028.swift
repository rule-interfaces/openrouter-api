public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ImageGenerationServerTool.TypeValue
        public var background: OpenRouter.ImageGenerationServerTool.Background?
        public var inputFidelity: OpenRouter.ImageGenerationServerTool.InputFidelity?
        public var inputImageMask: OpenRouter.ImageGenerationServerTool.InputImageMask?
        public var model: String?
        public var moderation: OpenRouter.ImageGenerationServerTool.Moderation?
        public var outputCompression: Int64?
        public var outputFormat: OpenRouter.ImageGenerationServerTool.OutputFormat?
        public var partialImages: Int64?
        public var quality: OpenRouter.ImageGenerationServerTool.Quality?
        public var size: String?

        public init(
            background: OpenRouter.ImageGenerationServerTool.Background? = nil,
            inputFidelity: OpenRouter.ImageGenerationServerTool.InputFidelity? = nil,
            inputImageMask: OpenRouter.ImageGenerationServerTool.InputImageMask? = nil,
            model: String? = nil,
            moderation: OpenRouter.ImageGenerationServerTool.Moderation? = nil,
            outputCompression: Int64? = nil,
            outputFormat: OpenRouter.ImageGenerationServerTool.OutputFormat? = nil,
            partialImages: Int64? = nil,
            quality: OpenRouter.ImageGenerationServerTool.Quality? = nil,
            size: String? = nil
        ) {
            self.background = background
            self.inputFidelity = inputFidelity
            self.inputImageMask = inputImageMask
            self.model = model
            self.moderation = moderation
            self.outputCompression = outputCompression
            self.outputFormat = outputFormat
            self.partialImages = partialImages
            self.quality = quality
            self.size = size
            self.type = .imageGeneration
        }

        private init(
            type: OpenRouter.ImageGenerationServerTool.TypeValue,
            background: OpenRouter.ImageGenerationServerTool.Background?,
            inputFidelity: OpenRouter.ImageGenerationServerTool.InputFidelity?,
            inputImageMask: OpenRouter.ImageGenerationServerTool.InputImageMask?,
            model: String?,
            moderation: OpenRouter.ImageGenerationServerTool.Moderation?,
            outputCompression: Int64?,
            outputFormat: OpenRouter.ImageGenerationServerTool.OutputFormat?,
            partialImages: Int64?,
            quality: OpenRouter.ImageGenerationServerTool.Quality?,
            size: String?
        ) {
            self.type = type
            self.background = background
            self.inputFidelity = inputFidelity
            self.inputImageMask = inputImageMask
            self.model = model
            self.moderation = moderation
            self.outputCompression = outputCompression
            self.outputFormat = outputFormat
            self.partialImages = partialImages
            self.quality = quality
            self.size = size
        }
    }
}

extension OpenRouter.ImageGenerationServerTool.Background {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "transparent": .transparent
            case "opaque": .opaque
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transparent: "transparent"
        case .opaque: "opaque"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenerationServerTool.InputFidelity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenerationServerTool.Moderation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenerationServerTool.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "webp": .webp
            case "jpeg": .jpeg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .webp: "webp"
        case .jpeg: "jpeg"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenerationServerTool.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenerationServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenerationServerTool {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension OpenRouter.ImageGenerationServerTool {
    public enum InputFidelity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension OpenRouter.ImageGenerationServerTool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImageMask: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var imageUrl: String?

        public init(fileId: String? = nil, imageUrl: String? = nil) {
            self.fileId = fileId
            self.imageUrl = imageUrl
        }
    }
}

extension OpenRouter.ImageGenerationServerTool {
    public enum Moderation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case other(String)
    }
}

extension OpenRouter.ImageGenerationServerTool {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case webp
        case jpeg
        case other(String)
    }
}

extension OpenRouter.ImageGenerationServerTool {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case auto
        case other(String)
    }
}

extension OpenRouter.ImageGenerationServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGeneration = "image_generation"
    }
}
