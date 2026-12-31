public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWorkspaceResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.Workspace

        public init(data: OpenRouter.Workspace) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWorkspaceResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.Workspace

        public init(data: OpenRouter.Workspace) {
            self.data = data
        }
    }
}
