public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArmorContext: Hashable, Sendable, JSON.Coded {
        public var v: Double
        public var autoMode: OpenRouter.ArmorAutoMode?
        @Rest
        public var additional: [String: JSON]

        public init(v: Double, autoMode: OpenRouter.ArmorAutoMode? = nil, additional: [String: JSON] = [:]) {
            self.v = v
            self.autoMode = autoMode
            self.additional = additional
        }
    }
}
