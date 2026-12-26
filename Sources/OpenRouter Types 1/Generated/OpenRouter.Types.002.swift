public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsImageAsset: Hashable, Sendable, JSON.Coded {
        public var dataBase64: String
        public var format: OpenRouter.DecisionsImageAsset.Format
        public var type: String?

        public init(dataBase64: String, format: OpenRouter.DecisionsImageAsset.Format, type: String? = nil) {
            self.dataBase64 = dataBase64
            self.format = format
            self.type = type
        }
    }
}

extension OpenRouter.DecisionsImageAsset.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "jpg": .jpg
            case "jpeg": .jpeg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .jpg: "jpg"
        case .jpeg: "jpeg"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DecisionsImageAsset {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpg
        case jpeg
        case other(String)
    }
}
