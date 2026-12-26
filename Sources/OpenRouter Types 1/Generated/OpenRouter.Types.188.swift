public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DebugEvent: Hashable, Sendable, JSON.Coded {
        public var debug: OpenRouter.DebugEvent.Debug
        public var sequenceNumber: Int64
        public let type: OpenRouter.DebugEvent.TypeValue

        public init(debug: OpenRouter.DebugEvent.Debug, sequenceNumber: Int64) {
            self.debug = debug
            self.sequenceNumber = sequenceNumber
            self.type = .responseDebug
        }

        private init(debug: OpenRouter.DebugEvent.Debug, sequenceNumber: Int64, type: OpenRouter.DebugEvent.TypeValue) {
            self.debug = debug
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.DebugEvent.Debug.Timings.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adapter_request": .adapterRequest
            case "upstream_headers_received": .upstreamHeadersReceived
            case "first_token_received": .firstTokenReceived
            case "upstream_body_ended": .upstreamBodyEnded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adapterRequest: "adapter_request"
        case .upstreamHeadersReceived: "upstream_headers_received"
        case .firstTokenReceived: "first_token_received"
        case .upstreamBodyEnded: "upstream_body_ended"
        case .other(let value): value
        }
    }
}

extension OpenRouter.DebugEvent.Debug.Timings {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adapterRequest
        case upstreamHeadersReceived
        case firstTokenReceived
        case upstreamBodyEnded
        case other(String)
    }
}

extension OpenRouter.DebugEvent.Debug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timings: Hashable, Sendable, JSON.Coded {
        public var epochMs: Int64
        public var event: OpenRouter.DebugEvent.Debug.Timings.Event
        public var startMs: Int64

        public init(epochMs: Int64, event: OpenRouter.DebugEvent.Debug.Timings.Event, startMs: Int64) {
            self.epochMs = epochMs
            self.event = event
            self.startMs = startMs
        }
    }
}

extension OpenRouter.DebugEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DebugEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Debug: Hashable, Sendable, JSON.Coded {
        public var echoUpstreamBody: JSON?
        public var timings: OpenRouter.DebugEvent.Debug.Timings?

        public init(echoUpstreamBody: JSON? = nil, timings: OpenRouter.DebugEvent.Debug.Timings? = nil) {
            self.echoUpstreamBody = echoUpstreamBody
            self.timings = timings
        }
    }
}

extension OpenRouter.DebugEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseDebug = "response.debug"
    }
}
