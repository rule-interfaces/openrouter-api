public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoModel: Hashable, Sendable, JSON.Coded {
        public var allowedPassthroughParameters: [String]
        public var canonicalSlug: String
        public var created: Int64
        public var id: String
        public var name: String
        public var requiredInputModalities: [OpenRouter.VideoModel.RequiredInputModalities]
        public var creativity: [Int64]?
        public var defaultResolution: OpenRouter.VideoModel.DefaultResolution?
        public var description: String?
        public var generateAudio: Bool?
        public var huggingFaceId: String?
        public var inputModalities: [OpenRouter.ModelInputModalityV2]?
        public var outputModalities: [OpenRouter.ModelOutputModalityV2]?
        public var pricingSkus: [String: String]?
        public var seed: Bool?
        public var supportedAspectRatios: [OpenRouter.VideoModel.SupportedAspectRatios]?
        public var supportedDurations: [Int64]?
        public var supportedFrameImages: [OpenRouter.VideoModel.SupportedFrameImages]?
        public var supportedQualities: [OpenRouter.VideoModel.SupportedQualities]?
        public var supportedResolutions: [OpenRouter.VideoModel.SupportedResolutions]?
        public var supportedSizes: [OpenRouter.VideoModel.SupportedSizes]?
        public var supportedTasks: [OpenRouter.VideoModel.SupportedTasks]?
        public var upscaleFactor: OpenRouter.VideoModel.UpscaleFactor?

        public init(
            allowedPassthroughParameters: [String],
            canonicalSlug: String,
            created: Int64,
            id: String,
            name: String,
            requiredInputModalities: [OpenRouter.VideoModel.RequiredInputModalities],
            creativity: [Int64]? = nil,
            defaultResolution: OpenRouter.VideoModel.DefaultResolution? = nil,
            description: String? = nil,
            generateAudio: Bool? = nil,
            huggingFaceId: String? = nil,
            inputModalities: [OpenRouter.ModelInputModalityV2]? = nil,
            outputModalities: [OpenRouter.ModelOutputModalityV2]? = nil,
            pricingSkus: [String: String]? = nil,
            seed: Bool? = nil,
            supportedAspectRatios: [OpenRouter.VideoModel.SupportedAspectRatios]? = nil,
            supportedDurations: [Int64]? = nil,
            supportedFrameImages: [OpenRouter.VideoModel.SupportedFrameImages]? = nil,
            supportedQualities: [OpenRouter.VideoModel.SupportedQualities]? = nil,
            supportedResolutions: [OpenRouter.VideoModel.SupportedResolutions]? = nil,
            supportedSizes: [OpenRouter.VideoModel.SupportedSizes]? = nil,
            supportedTasks: [OpenRouter.VideoModel.SupportedTasks]? = nil,
            upscaleFactor: OpenRouter.VideoModel.UpscaleFactor? = nil
        ) {
            self.allowedPassthroughParameters = allowedPassthroughParameters
            self.canonicalSlug = canonicalSlug
            self.created = created
            self.id = id
            self.name = name
            self.requiredInputModalities = requiredInputModalities
            self.creativity = creativity
            self.defaultResolution = defaultResolution
            self.description = description
            self.generateAudio = generateAudio
            self.huggingFaceId = huggingFaceId
            self.inputModalities = inputModalities
            self.outputModalities = outputModalities
            self.pricingSkus = pricingSkus
            self.seed = seed
            self.supportedAspectRatios = supportedAspectRatios
            self.supportedDurations = supportedDurations
            self.supportedFrameImages = supportedFrameImages
            self.supportedQualities = supportedQualities
            self.supportedResolutions = supportedResolutions
            self.supportedSizes = supportedSizes
            self.supportedTasks = supportedTasks
            self.upscaleFactor = upscaleFactor
        }
    }
}

extension OpenRouter.VideoModel.DefaultResolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "360p": ._360P
            case "480p": ._480P
            case "720p": ._720P
            case "768p": ._768P
            case "1080p": ._1080P
            case "1K": ._1K
            case "2K": ._2K
            case "4K": ._4K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._360P: "360p"
        case ._480P: "480p"
        case ._720P: "720p"
        case ._768P: "768p"
        case ._1080P: "1080p"
        case ._1K: "1K"
        case ._2K: "2K"
        case ._4K: "4K"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel.RequiredInputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            case "audio": .audio
            case "video": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .audio: "audio"
        case .video: "video"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel.SupportedAspectRatios {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "16:9": ._169
            case "9:16": ._916
            case "1:1": ._11
            case "4:3": ._43
            case "3:4": ._34
            case "3:2": ._32
            case "2:3": ._23
            case "21:9": ._219
            case "9:21": ._921
            case "2:1": ._21
            case "5:2": ._52
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._169: "16:9"
        case ._916: "9:16"
        case ._11: "1:1"
        case ._43: "4:3"
        case ._34: "3:4"
        case ._32: "3:2"
        case ._23: "2:3"
        case ._219: "21:9"
        case ._921: "9:21"
        case ._21: "2:1"
        case ._52: "5:2"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel.SupportedFrameImages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_frame": .firstFrame
            case "last_frame": .lastFrame
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstFrame: "first_frame"
        case .lastFrame: "last_frame"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel.SupportedQualities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel.SupportedResolutions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "360p": ._360P
            case "480p": ._480P
            case "720p": ._720P
            case "768p": ._768P
            case "1080p": ._1080P
            case "1K": ._1K
            case "2K": ._2K
            case "4K": ._4K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._360P: "360p"
        case ._480P: "480p"
        case ._720P: "720p"
        case ._768P: "768p"
        case ._1080P: "1080p"
        case ._1K: "1K"
        case ._2K: "2K"
        case ._4K: "4K"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel.SupportedSizes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "360x360": ._360X360
            case "360x480": ._360X480
            case "360x540": ._360X540
            case "360x640": ._360X640
            case "360x840": ._360X840
            case "480x360": ._480X360
            case "480x480": ._480X480
            case "480x640": ._480X640
            case "480x720": ._480X720
            case "480x854": ._480X854
            case "480x1120": ._480X1120
            case "496x864": ._496X864
            case "540x360": ._540X360
            case "560x752": ._560X752
            case "640x360": ._640X360
            case "640x480": ._640X480
            case "640x640": ._640X640
            case "720x360": ._720X360
            case "720x480": ._720X480
            case "720x720": ._720X720
            case "720x960": ._720X960
            case "720x1080": ._720X1080
            case "720x1280": ._720X1280
            case "720x1680": ._720X1680
            case "752x560": ._752X560
            case "768x768": ._768X768
            case "768x1024": ._768X1024
            case "768x1152": ._768X1152
            case "768x1366": ._768X1366
            case "768x1792": ._768X1792
            case "834x1112": ._834X1112
            case "840x360": ._840X360
            case "854x480": ._854X480
            case "864x496": ._864X496
            case "960x480": ._960X480
            case "900x360": ._900X360
            case "960x720": ._960X720
            case "960x960": ._960X960
            case "992x432": ._992X432
            case "1024x768": ._1024X768
            case "1080x720": ._1080X720
            case "1080x1080": ._1080X1080
            case "1080x1440": ._1080X1440
            case "1080x1620": ._1080X1620
            case "1080x1920": ._1080X1920
            case "1080x2520": ._1080X2520
            case "1112x834": ._1112X834
            case "1120x480": ._1120X480
            case "1152x768": ._1152X768
            case "1200x480": ._1200X480
            case "1280x720": ._1280X720
            case "1366x768": ._1366X768
            case "1440x720": ._1440X720
            case "1440x1080": ._1440X1080
            case "1440x1440": ._1440X1440
            case "1440x1920": ._1440X1920
            case "1440x2160": ._1440X2160
            case "1440x2560": ._1440X2560
            case "1440x3360": ._1440X3360
            case "1470x630": ._1470X630
            case "1536x768": ._1536X768
            case "1620x1080": ._1620X1080
            case "1680x720": ._1680X720
            case "1792x768": ._1792X768
            case "1800x720": ._1800X720
            case "1920x768": ._1920X768
            case "1920x1080": ._1920X1080
            case "1920x1440": ._1920X1440
            case "2160x1080": ._2160X1080
            case "2160x1440": ._2160X1440
            case "2160x2160": ._2160X2160
            case "2160x2880": ._2160X2880
            case "2160x3240": ._2160X3240
            case "2160x3840": ._2160X3840
            case "2160x5040": ._2160X5040
            case "2520x1080": ._2520X1080
            case "2560x1440": ._2560X1440
            case "2880x1440": ._2880X1440
            case "2700x1080": ._2700X1080
            case "2880x2160": ._2880X2160
            case "3240x2160": ._3240X2160
            case "3360x1440": ._3360X1440
            case "3600x1440": ._3600X1440
            case "3840x2160": ._3840X2160
            case "4320x2160": ._4320X2160
            case "5040x2160": ._5040X2160
            case "5400x2160": ._5400X2160
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._360X360: "360x360"
        case ._360X480: "360x480"
        case ._360X540: "360x540"
        case ._360X640: "360x640"
        case ._360X840: "360x840"
        case ._480X360: "480x360"
        case ._480X480: "480x480"
        case ._480X640: "480x640"
        case ._480X720: "480x720"
        case ._480X854: "480x854"
        case ._480X1120: "480x1120"
        case ._496X864: "496x864"
        case ._540X360: "540x360"
        case ._560X752: "560x752"
        case ._640X360: "640x360"
        case ._640X480: "640x480"
        case ._640X640: "640x640"
        case ._720X360: "720x360"
        case ._720X480: "720x480"
        case ._720X720: "720x720"
        case ._720X960: "720x960"
        case ._720X1080: "720x1080"
        case ._720X1280: "720x1280"
        case ._720X1680: "720x1680"
        case ._752X560: "752x560"
        case ._768X768: "768x768"
        case ._768X1024: "768x1024"
        case ._768X1152: "768x1152"
        case ._768X1366: "768x1366"
        case ._768X1792: "768x1792"
        case ._834X1112: "834x1112"
        case ._840X360: "840x360"
        case ._854X480: "854x480"
        case ._864X496: "864x496"
        case ._960X480: "960x480"
        case ._900X360: "900x360"
        case ._960X720: "960x720"
        case ._960X960: "960x960"
        case ._992X432: "992x432"
        case ._1024X768: "1024x768"
        case ._1080X720: "1080x720"
        case ._1080X1080: "1080x1080"
        case ._1080X1440: "1080x1440"
        case ._1080X1620: "1080x1620"
        case ._1080X1920: "1080x1920"
        case ._1080X2520: "1080x2520"
        case ._1112X834: "1112x834"
        case ._1120X480: "1120x480"
        case ._1152X768: "1152x768"
        case ._1200X480: "1200x480"
        case ._1280X720: "1280x720"
        case ._1366X768: "1366x768"
        case ._1440X720: "1440x720"
        case ._1440X1080: "1440x1080"
        case ._1440X1440: "1440x1440"
        case ._1440X1920: "1440x1920"
        case ._1440X2160: "1440x2160"
        case ._1440X2560: "1440x2560"
        case ._1440X3360: "1440x3360"
        case ._1470X630: "1470x630"
        case ._1536X768: "1536x768"
        case ._1620X1080: "1620x1080"
        case ._1680X720: "1680x720"
        case ._1792X768: "1792x768"
        case ._1800X720: "1800x720"
        case ._1920X768: "1920x768"
        case ._1920X1080: "1920x1080"
        case ._1920X1440: "1920x1440"
        case ._2160X1080: "2160x1080"
        case ._2160X1440: "2160x1440"
        case ._2160X2160: "2160x2160"
        case ._2160X2880: "2160x2880"
        case ._2160X3240: "2160x3240"
        case ._2160X3840: "2160x3840"
        case ._2160X5040: "2160x5040"
        case ._2520X1080: "2520x1080"
        case ._2560X1440: "2560x1440"
        case ._2880X1440: "2880x1440"
        case ._2700X1080: "2700x1080"
        case ._2880X2160: "2880x2160"
        case ._3240X2160: "3240x2160"
        case ._3360X1440: "3360x1440"
        case ._3600X1440: "3600x1440"
        case ._3840X2160: "3840x2160"
        case ._4320X2160: "4320x2160"
        case ._5040X2160: "5040x2160"
        case ._5400X2160: "5400x2160"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel.SupportedTasks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generate": .generate
            case "edit": .edit
            case "extend": .extend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generate: "generate"
        case .edit: "edit"
        case .extend: "extend"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VideoModel {
    public enum DefaultResolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _360P
        case _480P
        case _720P
        case _768P
        case _1080P
        case _1K
        case _2K
        case _4K
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    public enum RequiredInputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case audio
        case video
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    public enum SupportedAspectRatios: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _169
        case _916
        case _11
        case _43
        case _34
        case _32
        case _23
        case _219
        case _921
        case _21
        case _52
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    public enum SupportedFrameImages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstFrame
        case lastFrame
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    public enum SupportedQualities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    public enum SupportedResolutions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _360P
        case _480P
        case _720P
        case _768P
        case _1080P
        case _1K
        case _2K
        case _4K
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    public enum SupportedSizes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _360X360
        case _360X480
        case _360X540
        case _360X640
        case _360X840
        case _480X360
        case _480X480
        case _480X640
        case _480X720
        case _480X854
        case _480X1120
        case _496X864
        case _540X360
        case _560X752
        case _640X360
        case _640X480
        case _640X640
        case _720X360
        case _720X480
        case _720X720
        case _720X960
        case _720X1080
        case _720X1280
        case _720X1680
        case _752X560
        case _768X768
        case _768X1024
        case _768X1152
        case _768X1366
        case _768X1792
        case _834X1112
        case _840X360
        case _854X480
        case _864X496
        case _960X480
        case _900X360
        case _960X720
        case _960X960
        case _992X432
        case _1024X768
        case _1080X720
        case _1080X1080
        case _1080X1440
        case _1080X1620
        case _1080X1920
        case _1080X2520
        case _1112X834
        case _1120X480
        case _1152X768
        case _1200X480
        case _1280X720
        case _1366X768
        case _1440X720
        case _1440X1080
        case _1440X1440
        case _1440X1920
        case _1440X2160
        case _1440X2560
        case _1440X3360
        case _1470X630
        case _1536X768
        case _1620X1080
        case _1680X720
        case _1792X768
        case _1800X720
        case _1920X768
        case _1920X1080
        case _1920X1440
        case _2160X1080
        case _2160X1440
        case _2160X2160
        case _2160X2880
        case _2160X3240
        case _2160X3840
        case _2160X5040
        case _2520X1080
        case _2560X1440
        case _2880X1440
        case _2700X1080
        case _2880X2160
        case _3240X2160
        case _3360X1440
        case _3600X1440
        case _3840X2160
        case _4320X2160
        case _5040X2160
        case _5400X2160
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    public enum SupportedTasks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generate
        case edit
        case extend
        case other(String)
    }
}

extension OpenRouter.VideoModel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpscaleFactor: Hashable, Sendable, JSON.Coded {
        public var max: Double?
        public var min: Double?

        public init(max: Double? = nil, min: Double? = nil) {
            self.max = max
            self.min = min
        }
    }
}
