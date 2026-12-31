public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerReferenceEnvironment: Hashable, Sendable, JSON.Coded {
        public var containerId: String
        public let type: OpenRouter.ContainerReferenceEnvironment.TypeValue
        public var fileIds: [String]?
        public var networkPolicy: OpenRouter.ContainerNetworkPolicy?

        public init(containerId: String, fileIds: [String]? = nil, networkPolicy: OpenRouter.ContainerNetworkPolicy? = nil) {
            self.containerId = containerId
            self.fileIds = fileIds
            self.networkPolicy = networkPolicy
            self.type = .containerReference
        }

        private init(containerId: String, type: OpenRouter.ContainerReferenceEnvironment.TypeValue, fileIds: [String]?, networkPolicy: OpenRouter.ContainerNetworkPolicy?) {
            self.containerId = containerId
            self.type = type
            self.fileIds = fileIds
            self.networkPolicy = networkPolicy
        }
    }
}

extension OpenRouter.ContainerReferenceEnvironment.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContainerReferenceEnvironment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerReference = "container_reference"
    }
}
