public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ApplyPatchServerTool.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: OpenRouter.ApplyPatchServerTool.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.ApplyPatchServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}
