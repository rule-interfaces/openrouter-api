public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagePricingEntry: Hashable, Sendable, JSON.Coded {
        public var billable: OpenRouter.ImagePricingEntry.Billable
        public var costUsd: Double
        public var unit: OpenRouter.ImagePricingEntry.Unit
        public var variant: String?

        public init(billable: OpenRouter.ImagePricingEntry.Billable, costUsd: Double, unit: OpenRouter.ImagePricingEntry.Unit, variant: String? = nil) {
            self.billable = billable
            self.costUsd = costUsd
            self.unit = unit
            self.variant = variant
        }
    }
}

extension OpenRouter.ImagePricingEntry.Billable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "output_image": .outputImage
            case "input_image": .inputImage
            case "input_font": .inputFont
            case "input_reference": .inputReference
            case "input_text": .inputText
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outputImage: "output_image"
        case .inputImage: "input_image"
        case .inputFont: "input_font"
        case .inputReference: "input_reference"
        case .inputText: "input_text"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImagePricingEntry.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request": .request
            case "image": .image
            case "megapixel": .megapixel
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .request: "request"
        case .image: "image"
        case .megapixel: "megapixel"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImagePricingEntry {
    public enum Billable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outputImage
        case inputImage
        case inputFont
        case inputReference
        case inputText
        case other(String)
    }
}

extension OpenRouter.ImagePricingEntry {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case request
        case image
        case megapixel
        case token
        case other(String)
    }
}
