public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputArmorBlockedItem: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var callId: String
        public var explanation: String
        public var id: String
        public var name: String
        public var reason: String
        public let status: OpenRouter.OutputArmorBlockedItem.Status
        public let type: OpenRouter.OutputArmorBlockedItem.TypeValue
        public var namespace: String?

        public init(arguments: String, callId: String, explanation: String, id: String, name: String, reason: String, namespace: String? = nil) {
            self.arguments = arguments
            self.callId = callId
            self.explanation = explanation
            self.id = id
            self.name = name
            self.reason = reason
            self.namespace = namespace
            self.status = .completed
            self.type = .openrouterArmorBlocked
        }

        private init(
            arguments: String,
            callId: String,
            explanation: String,
            id: String,
            name: String,
            reason: String,
            status: OpenRouter.OutputArmorBlockedItem.Status,
            type: OpenRouter.OutputArmorBlockedItem.TypeValue,
            namespace: String?
        ) {
            self.arguments = arguments
            self.callId = callId
            self.explanation = explanation
            self.id = id
            self.name = name
            self.reason = reason
            self.status = status
            self.type = type
            self.namespace = namespace
        }
    }
}

extension OpenRouter.OutputArmorBlockedItem.Status {
    public var description: String { rawValue }
}

extension OpenRouter.OutputArmorBlockedItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputArmorBlockedItem {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}

extension OpenRouter.OutputArmorBlockedItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterArmorBlocked = "openrouter:armor_blocked"
    }
}
