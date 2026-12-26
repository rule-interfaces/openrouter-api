import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingOverride: Hashable, Sendable, JSON.Coded {
        public var audio: String?
        public var completion: String?
        public var inputAudioCache: String?
        public var inputCacheRead: String?
        public var inputCacheWrite: String?
        @Named("input_cache_write_1h")
        public var inputCacheWrite1H: String?
        public var minPromptTokens: Double?
        public var minUnitIndex: Double?
        public var prompt: String?
        public var utcDays: [OpenRouter.PricingOverride.UtcDays]?
        public var utcEnd: Double?
        public var utcStart: Double?

        public init(
            audio: String? = nil,
            completion: String? = nil,
            inputAudioCache: String? = nil,
            inputCacheRead: String? = nil,
            inputCacheWrite: String? = nil,
            inputCacheWrite1H: String? = nil,
            minPromptTokens: Double? = nil,
            minUnitIndex: Double? = nil,
            prompt: String? = nil,
            utcDays: [OpenRouter.PricingOverride.UtcDays]? = nil,
            utcEnd: Double? = nil,
            utcStart: Double? = nil
        ) {
            self.audio = audio
            self.completion = completion
            self.inputAudioCache = inputAudioCache
            self.inputCacheRead = inputCacheRead
            self.inputCacheWrite = inputCacheWrite
            self.inputCacheWrite1H = inputCacheWrite1H
            self.minPromptTokens = minPromptTokens
            self.minUnitIndex = minUnitIndex
            self.prompt = prompt
            self.utcDays = utcDays
            self.utcEnd = utcEnd
            self.utcStart = utcStart
        }
    }
}

extension OpenRouter.PricingOverride.UtcDays {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monday": .monday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            case "thursday": .thursday
            case "friday": .friday
            case "saturday": .saturday
            case "sunday": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monday: "monday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .thursday: "thursday"
        case .friday: "friday"
        case .saturday: "saturday"
        case .sunday: "sunday"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PricingOverride {
    public enum UtcDays: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}
