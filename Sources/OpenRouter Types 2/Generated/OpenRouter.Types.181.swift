public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchUserLocationServerTool: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var region: String?
        public var timezone: String?
        public var type: String?

        public init(city: String? = nil, country: String? = nil, region: String? = nil, timezone: String? = nil, type: String? = nil) {
            self.city = city
            self.country = country
            self.region = region
            self.timezone = timezone
            self.type = type
        }
    }
}
