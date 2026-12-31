public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerAutoEnvironment: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ContainerAutoEnvironment.TypeValue
        public var fileIds: [String]?
        public var networkPolicy: OpenRouter.ContainerNetworkPolicy?

        public init(fileIds: [String]? = nil, networkPolicy: OpenRouter.ContainerNetworkPolicy? = nil) {
            self.fileIds = fileIds
            self.networkPolicy = networkPolicy
            self.type = .containerAuto
        }

        private init(type: OpenRouter.ContainerAutoEnvironment.TypeValue, fileIds: [String]?, networkPolicy: OpenRouter.ContainerNetworkPolicy?) {
            self.type = type
            self.fileIds = fileIds
            self.networkPolicy = networkPolicy
        }
    }
}

extension OpenRouter.ContainerAutoEnvironment.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContainerAutoEnvironment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerAuto = "container_auto"
    }
}
