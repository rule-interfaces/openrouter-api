public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceConfig: Hashable, Sendable, JSON.Coded {
        public var generationName: String?
        public var parentSpanId: String?
        public var spanName: String?
        public var traceId: String?
        public var traceName: String?
        @Rest
        public var additional: [String: JSON]

        public init(generationName: String? = nil, parentSpanId: String? = nil, spanName: String? = nil, traceId: String? = nil, traceName: String? = nil, additional: [String: JSON] = [:]) {
            self.generationName = generationName
            self.parentSpanId = parentSpanId
            self.spanName = spanName
            self.traceId = traceId
            self.traceName = traceName
            self.additional = additional
        }
    }
}
