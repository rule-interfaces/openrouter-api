public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouterParams: Hashable, Sendable, JSON.Coded {
        public var qualityFloor: Double?
        public var throughputFloor: Double?
        public var versionGroup: String?
        @Rest
        public var additional: [String: JSON]

        public init(qualityFloor: Double? = nil, throughputFloor: Double? = nil, versionGroup: String? = nil, additional: [String: JSON] = [:]) {
            self.qualityFloor = qualityFloor
            self.throughputFloor = throughputFloor
            self.versionGroup = versionGroup
            self.additional = additional
        }
    }
}
