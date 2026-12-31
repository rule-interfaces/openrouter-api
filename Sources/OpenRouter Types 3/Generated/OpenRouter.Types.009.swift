public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchDeletedObject: Hashable, Sendable, JSON.Coded {
        public var deletion: OpenRouter.BatchDeletionTargets
        public var id: String
        public let object: OpenRouter.BatchDeletedObject.Object

        public init(deletion: OpenRouter.BatchDeletionTargets, id: String) {
            self.deletion = deletion
            self.id = id
            self.object = .batch
        }

        private init(deletion: OpenRouter.BatchDeletionTargets, id: String, object: OpenRouter.BatchDeletedObject.Object) {
            self.deletion = deletion
            self.id = id
            self.object = object
        }
    }
}

extension OpenRouter.BatchDeletedObject.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchDeletedObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}
