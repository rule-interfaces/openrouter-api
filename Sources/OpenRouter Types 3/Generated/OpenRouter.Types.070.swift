public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum ModelInputModalityV2: Hashable, Sendable, JSON.Coded {
        indirect case text(OpenRouter.ModelInputModalityV2.Text)
        indirect case image(OpenRouter.ModelInputModalityV2.Image)
        indirect case video(OpenRouter.ModelInputModalityV2.Video)
        indirect case audio(OpenRouter.ModelInputModalityV2.Audio)
        indirect case file(OpenRouter.ModelInputModalityV2.File)
        indirect case decisions(OpenRouter.ModelInputModalityV2.Decisions)
        case other(JSON)
    }
}

extension OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxContextLength.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxContextLength {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxPromptLength.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxPromptLength {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Text.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxContextLength: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxContextLength.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxContextLength.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Text.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxPromptLength: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxPromptLength.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxPromptLength.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Text.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Text {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var maxContextLength: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxContextLength?
        public var maxPromptLength: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxPromptLength?

        public init(
            maxContextLength: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxContextLength? = nil,
            maxPromptLength: OpenRouter.ModelInputModalityV2.Text.SupportedInputs.MaxPromptLength? = nil
        ) {
            self.maxContextLength = maxContextLength
            self.maxPromptLength = maxPromptLength
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            case "original": .original
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case original
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/png": .imagePng
            case "image/jpeg": .imageJpeg
            case "image/webp": .imageWebp
            case "image/gif": .imageGif
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imagePng: "image/png"
        case .imageJpeg: "image/jpeg"
        case .imageWebp: "image/webp"
        case .imageGif: "image/gif"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imagePng
        case imageJpeg
        case imageWebp
        case imageGif
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxContentSizeBytes.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxContentSizeBytes {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxPixels.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxPixels {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxTotalContentSizeBytes.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxTotalContentSizeBytes {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reference": .reference
            case "first_frame": .firstFrame
            case "last_frame": .lastFrame
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reference: "reference"
        case .firstFrame: "first_frame"
        case .lastFrame: "last_frame"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reference
        case firstFrame
        case lastFrame
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "url": .url
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "url"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case base64
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailLevels: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels.TypeValue, values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Formats: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats.TypeValue, values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxContentSizeBytes: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxContentSizeBytes.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxContentSizeBytes.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxPixels: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxPixels.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxPixels.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxTotalContentSizeBytes: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxTotalContentSizeBytes.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxTotalContentSizeBytes.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References.TypeValue
        public var max: Int64?
        public var min: Int64?
        public var unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References.Unit?

        public init(max: Int64? = nil, min: Int64? = nil, unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References.Unit? = nil) {
            self.max = max
            self.min = min
            self.unit = unit
            self.type = .integer
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References.TypeValue,
            max: Int64?,
            min: Int64?,
            unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References.Unit?
        ) {
            self.type = type
            self.max = max
            self.min = min
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role.TypeValue, values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SideLength: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength.TypeValue
        public var max: Int64?
        public var min: Int64?
        public var unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength.Unit?

        public init(max: Int64? = nil, min: Int64? = nil, unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength.Unit? = nil) {
            self.max = max
            self.min = min
            self.unit = unit
            self.type = .integer
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength.TypeValue,
            max: Int64?,
            min: Int64?,
            unit: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength.Unit?
        ) {
            self.type = type
            self.max = max
            self.min = min
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources.TypeValue, values: [OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Image {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var detailLevels: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels?
        public var formats: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats?
        public var maxContentSizeBytes: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxContentSizeBytes?
        public var maxPixels: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxPixels?
        public var maxTotalContentSizeBytes: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxTotalContentSizeBytes?
        public var references: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References?
        public var role: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role?
        public var sideLength: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength?
        public var sources: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources?

        public init(
            detailLevels: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.DetailLevels? = nil,
            formats: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Formats? = nil,
            maxContentSizeBytes: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxContentSizeBytes? = nil,
            maxPixels: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxPixels? = nil,
            maxTotalContentSizeBytes: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.MaxTotalContentSizeBytes? = nil,
            references: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.References? = nil,
            role: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Role? = nil,
            sideLength: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.SideLength? = nil,
            sources: OpenRouter.ModelInputModalityV2.Image.SupportedInputs.Sources? = nil
        ) {
            self.detailLevels = detailLevels
            self.formats = formats
            self.maxContentSizeBytes = maxContentSizeBytes
            self.maxPixels = maxPixels
            self.maxTotalContentSizeBytes = maxTotalContentSizeBytes
            self.references = references
            self.role = role
            self.sideLength = sideLength
            self.sources = sources
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Image {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "video/mp4": .videoMp4
            case "video/webm": .videoWebm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .videoMp4: "video/mp4"
        case .videoWebm: "video/webm"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case videoMp4
        case videoWebm
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxContentSizeBytes.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxContentSizeBytes {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxDurationSeconds.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxDurationSeconds {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "url": .url
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "url"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case base64
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Formats: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats.TypeValue, values: [OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxContentSizeBytes: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxContentSizeBytes.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxContentSizeBytes.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxDurationSeconds: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var unit: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxDurationSeconds.Unit?

        public init(value: Double, unit: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxDurationSeconds.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources.TypeValue, values: [OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var formats: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats?
        public var maxContentSizeBytes: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxContentSizeBytes?
        public var maxDurationSeconds: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxDurationSeconds?
        public var sources: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources?

        public init(
            formats: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Formats? = nil,
            maxContentSizeBytes: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxContentSizeBytes? = nil,
            maxDurationSeconds: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.MaxDurationSeconds? = nil,
            sources: OpenRouter.ModelInputModalityV2.Video.SupportedInputs.Sources? = nil
        ) {
            self.formats = formats
            self.maxContentSizeBytes = maxContentSizeBytes
            self.maxDurationSeconds = maxDurationSeconds
            self.sources = sources
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Video {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case video
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio/wav": .audioWav
            case "audio/mpeg": .audioMpeg
            case "audio/pcm": .audioPcm
            case "audio/pcmu": .audioPcmu
            case "audio/pcma": .audioPcma
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audioWav: "audio/wav"
        case .audioMpeg: "audio/mpeg"
        case .audioPcm: "audio/pcm"
        case .audioPcmu: "audio/pcmu"
        case .audioPcma: "audio/pcma"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioWav
        case audioMpeg
        case audioPcm
        case audioPcmu
        case audioPcma
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxContentSizeBytes.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxContentSizeBytes {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxDurationSeconds.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxDurationSeconds {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "url": .url
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "url"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case base64
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Formats: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats.TypeValue, values: [OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxContentSizeBytes: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxContentSizeBytes.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxContentSizeBytes.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxDurationSeconds: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var unit: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxDurationSeconds.Unit?

        public init(value: Double, unit: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxDurationSeconds.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources.TypeValue, values: [OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var formats: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats?
        public var maxContentSizeBytes: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxContentSizeBytes?
        public var maxDurationSeconds: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxDurationSeconds?
        public var sources: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources?

        public init(
            formats: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Formats? = nil,
            maxContentSizeBytes: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxContentSizeBytes? = nil,
            maxDurationSeconds: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.MaxDurationSeconds? = nil,
            sources: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs.Sources? = nil
        ) {
            self.formats = formats
            self.maxContentSizeBytes = maxContentSizeBytes
            self.maxDurationSeconds = maxDurationSeconds
            self.sources = sources
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Audio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application/pdf": .applicationPdf
            case "text/plain": .textPlain
            case "text/markdown": .textMarkdown
            case "text/html": .textHtml
            case "text/csv": .textCsv
            case "application/json": .applicationJson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationPdf: "application/pdf"
        case .textPlain: "text/plain"
        case .textMarkdown: "text/markdown"
        case .textHtml: "text/html"
        case .textCsv: "text/csv"
        case .applicationJson: "application/json"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationPdf
        case textPlain
        case textMarkdown
        case textHtml
        case textCsv
        case applicationJson
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.MaxContentSizeBytes.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.MaxContentSizeBytes {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.References.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.References.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "pixel": .pixel
            case "byte": .byte
            case "token": .token
            case "character": .character
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .pixel: "pixel"
        case .byte: "byte"
        case .token: "token"
        case .character: "character"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.References {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.References {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case pixel
        case byte
        case token
        case character
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "url": .url
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "url"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case base64
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Formats: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats.TypeValue, values: [OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxContentSizeBytes: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var unit: OpenRouter.ModelInputModalityV2.File.SupportedInputs.MaxContentSizeBytes.Unit?

        public init(value: Int64, unit: OpenRouter.ModelInputModalityV2.File.SupportedInputs.MaxContentSizeBytes.Unit? = nil) {
            self.value = value
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.File.SupportedInputs.References.TypeValue
        public var max: Int64?
        public var min: Int64?
        public var unit: OpenRouter.ModelInputModalityV2.File.SupportedInputs.References.Unit?

        public init(max: Int64? = nil, min: Int64? = nil, unit: OpenRouter.ModelInputModalityV2.File.SupportedInputs.References.Unit? = nil) {
            self.max = max
            self.min = min
            self.unit = unit
            self.type = .integer
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.File.SupportedInputs.References.TypeValue,
            max: Int64?,
            min: Int64?,
            unit: OpenRouter.ModelInputModalityV2.File.SupportedInputs.References.Unit?
        ) {
            self.type = type
            self.max = max
            self.min = min
            self.unit = unit
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources.TypeValue, values: [OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var formats: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats?
        public var maxContentSizeBytes: OpenRouter.ModelInputModalityV2.File.SupportedInputs.MaxContentSizeBytes?
        public var references: OpenRouter.ModelInputModalityV2.File.SupportedInputs.References?
        public var sources: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources?

        public init(
            formats: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Formats? = nil,
            maxContentSizeBytes: OpenRouter.ModelInputModalityV2.File.SupportedInputs.MaxContentSizeBytes? = nil,
            references: OpenRouter.ModelInputModalityV2.File.SupportedInputs.References? = nil,
            sources: OpenRouter.ModelInputModalityV2.File.SupportedInputs.Sources? = nil
        ) {
            self.formats = formats
            self.maxContentSizeBytes = maxContentSizeBytes
            self.references = references
            self.sources = sources
        }
    }
}

extension OpenRouter.ModelInputModalityV2.File {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets.Values {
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

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case jpg
        case jpeg
        case webp
        case pdf
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image_url": .imageUrl
            case "input_audio": .inputAudio
            case "video_url": .videoUrl
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageUrl: "image_url"
        case .inputAudio: "input_audio"
        case .videoUrl: "video_url"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageUrl
        case inputAudio
        case videoUrl
        case file
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State.Values {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "object": .object
            case "array": .array
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .object: "object"
        case .array: "array"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State {
    public enum Values: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case object
        case array
        case other(String)
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets.TypeValue, values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaParts: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts.TypeValue, values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct State: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State.TypeValue
        public var values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State.Values]

        public init(values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State.Values]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State.TypeValue, values: [OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State.Values]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ModelInputModalityV2.Decisions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedInputs: Hashable, Sendable, JSON.Coded {
        public var assets: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets?
        public var mediaParts: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts?
        public var state: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State?

        public init(
            assets: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.Assets? = nil,
            mediaParts: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.MediaParts? = nil,
            state: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs.State? = nil
        ) {
            self.assets = assets
            self.mediaParts = mediaParts
            self.state = state
        }
    }
}

extension OpenRouter.ModelInputModalityV2.Decisions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisions
    }
}

extension OpenRouter.ModelInputModalityV2 {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try OpenRouter.ModelInputModalityV2.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .image(try OpenRouter.ModelInputModalityV2.Image.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("video") { return .video(try OpenRouter.ModelInputModalityV2.Video.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio") { return .audio(try OpenRouter.ModelInputModalityV2.Audio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .file(try OpenRouter.ModelInputModalityV2.File.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("decisions") { return .decisions(try OpenRouter.ModelInputModalityV2.Decisions.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try OpenRouter.ModelInputModalityV2.Text.coder.json(value)
                case .image(let value): try OpenRouter.ModelInputModalityV2.Image.coder.json(value)
                case .video(let value): try OpenRouter.ModelInputModalityV2.Video.coder.json(value)
                case .audio(let value): try OpenRouter.ModelInputModalityV2.Audio.coder.json(value)
                case .file(let value): try OpenRouter.ModelInputModalityV2.File.coder.json(value)
                case .decisions(let value): try OpenRouter.ModelInputModalityV2.Decisions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ModelInputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Text.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var supportedInputs: OpenRouter.ModelInputModalityV2.Text.SupportedInputs?

        public init(passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, supportedInputs: OpenRouter.ModelInputModalityV2.Text.SupportedInputs? = nil) {
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
            self.type = .text
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.Text.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            supportedInputs: OpenRouter.ModelInputModalityV2.Text.SupportedInputs?
        ) {
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
        }
    }
}

extension OpenRouter.ModelInputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Image.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var supportedInputs: OpenRouter.ModelInputModalityV2.Image.SupportedInputs?

        public init(passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, supportedInputs: OpenRouter.ModelInputModalityV2.Image.SupportedInputs? = nil) {
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
            self.type = .image
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.Image.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            supportedInputs: OpenRouter.ModelInputModalityV2.Image.SupportedInputs?
        ) {
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
        }
    }
}

extension OpenRouter.ModelInputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Video.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var supportedInputs: OpenRouter.ModelInputModalityV2.Video.SupportedInputs?

        public init(passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, supportedInputs: OpenRouter.ModelInputModalityV2.Video.SupportedInputs? = nil) {
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
            self.type = .video
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.Video.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            supportedInputs: OpenRouter.ModelInputModalityV2.Video.SupportedInputs?
        ) {
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
        }
    }
}

extension OpenRouter.ModelInputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Audio.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var supportedInputs: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs?

        public init(passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, supportedInputs: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs? = nil) {
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
            self.type = .audio
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.Audio.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            supportedInputs: OpenRouter.ModelInputModalityV2.Audio.SupportedInputs?
        ) {
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
        }
    }
}

extension OpenRouter.ModelInputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.File.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var supportedInputs: OpenRouter.ModelInputModalityV2.File.SupportedInputs?

        public init(passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, supportedInputs: OpenRouter.ModelInputModalityV2.File.SupportedInputs? = nil) {
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
            self.type = .file
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.File.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            supportedInputs: OpenRouter.ModelInputModalityV2.File.SupportedInputs?
        ) {
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
        }
    }
}

extension OpenRouter.ModelInputModalityV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decisions: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ModelInputModalityV2.Decisions.TypeValue
        public var passthroughParameters: [String: OpenRouter.ParameterDescriptor]?
        public var supportedInputs: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs?

        public init(passthroughParameters: [String: OpenRouter.ParameterDescriptor]? = nil, supportedInputs: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs? = nil) {
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
            self.type = .decisions
        }

        private init(
            type: OpenRouter.ModelInputModalityV2.Decisions.TypeValue,
            passthroughParameters: [String: OpenRouter.ParameterDescriptor]?,
            supportedInputs: OpenRouter.ModelInputModalityV2.Decisions.SupportedInputs?
        ) {
            self.type = type
            self.passthroughParameters = passthroughParameters
            self.supportedInputs = supportedInputs
        }
    }
}
