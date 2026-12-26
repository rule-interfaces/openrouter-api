public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STTEntity: Hashable, Sendable, JSON.Coded {
        public var endChar: Int64
        public var startChar: Int64
        public var text: String
        public var type: String

        public init(endChar: Int64, startChar: Int64, text: String, type: String) {
            self.endChar = endChar
            self.startChar = startChar
            self.text = text
            self.type = type
        }
    }
}
