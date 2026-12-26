public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionAsset: Hashable, Sendable, JSON.Coded {
        public var dataBase64: String
        public var format: OpenRouter.ExtractionAsset.Format
        public var type: OpenRouter.ExtractionAsset.TypeValue?

        public init(dataBase64: String, format: OpenRouter.ExtractionAsset.Format, type: OpenRouter.ExtractionAsset.TypeValue? = nil) {
            self.dataBase64 = dataBase64
            self.format = format
            self.type = type
        }
    }
}

extension OpenRouter.ExtractionAsset.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "jpg": .jpg
            case "jpeg": .jpeg
            case "webp": .webp
            case "pdf": .pdf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .jpg: "jpg"
        case .jpeg: "jpeg"
        case .webp: "webp"
        case .pdf: "pdf"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ExtractionAsset.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image": .image
            case "document": .document
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .image: "image"
        case .document: "document"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ExtractionAsset {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpg
        case jpeg
        case webp
        case pdf
        case other(String)
    }
}

extension OpenRouter.ExtractionAsset {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case image
        case document
        case other(String)
    }
}
