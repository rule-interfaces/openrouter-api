public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XSearchOptions: Hashable, Sendable, JSON.Coded {
        public var allowedXHandles: [String]?
        public var enableImageUnderstanding: Bool?
        public var enableVideoUnderstanding: Bool?
        public var excludedXHandles: [String]?
        public var fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            allowedXHandles: [String]? = nil,
            enableImageUnderstanding: Bool? = nil,
            enableVideoUnderstanding: Bool? = nil,
            excludedXHandles: [String]? = nil,
            fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.allowedXHandles = allowedXHandles
            self.enableImageUnderstanding = enableImageUnderstanding
            self.enableVideoUnderstanding = enableVideoUnderstanding
            self.excludedXHandles = excludedXHandles
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}
