public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicWebSearchToolUserLocation: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicWebSearchToolUserLocation.TypeValue
        public var city: String?
        public var country: String?
        public var region: String?
        public var timezone: String?

        public init(city: String? = nil, country: String? = nil, region: String? = nil, timezone: String? = nil) {
            self.city = city
            self.country = country
            self.region = region
            self.timezone = timezone
            self.type = .approximate
        }

        private init(type: OpenRouter.AnthropicWebSearchToolUserLocation.TypeValue, city: String?, country: String?, region: String?, timezone: String?) {
            self.type = type
            self.city = city
            self.country = country
            self.region = region
            self.timezone = timezone
        }
    }
}

extension OpenRouter.AnthropicWebSearchToolUserLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicWebSearchToolUserLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approximate
    }
}
