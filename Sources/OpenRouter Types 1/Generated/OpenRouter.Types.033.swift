public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerFile: Hashable, Sendable, JSON.Coded {
        public var bytes: Int64
        public var containerId: String
        public var createdAt: Int64
        public var id: String
        public let object: OpenRouter.ContainerFile.Object
        public var path: String
        public let source: OpenRouter.ContainerFile.Source

        public init(bytes: Int64, containerId: String, createdAt: Int64, id: String, path: String) {
            self.bytes = bytes
            self.containerId = containerId
            self.createdAt = createdAt
            self.id = id
            self.path = path
            self.object = .containerFile
            self.source = .assistant
        }

        private init(bytes: Int64, containerId: String, createdAt: Int64, id: String, object: OpenRouter.ContainerFile.Object, path: String, source: OpenRouter.ContainerFile.Source) {
            self.bytes = bytes
            self.containerId = containerId
            self.createdAt = createdAt
            self.id = id
            self.object = object
            self.path = path
            self.source = source
        }
    }
}

extension OpenRouter.ContainerFile.Object {
    public var description: String { rawValue }
}

extension OpenRouter.ContainerFile.Source {
    public var description: String { rawValue }
}

extension OpenRouter.ContainerFile {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFile = "container.file"
    }
}

extension OpenRouter.ContainerFile {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
