public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ApplyPatchServerToolOpenRouter.TypeValue
        public var parameters: OpenRouter.ApplyPatchServerToolConfig?

        public init(parameters: OpenRouter.ApplyPatchServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterApplyPatch
        }

        private init(type: OpenRouter.ApplyPatchServerToolOpenRouter.TypeValue, parameters: OpenRouter.ApplyPatchServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.ApplyPatchServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ApplyPatchServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterApplyPatch = "openrouter:apply_patch"
    }
}
