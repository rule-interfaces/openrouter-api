public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallAnalysisCompletedEvent: Hashable, Sendable, JSON.Coded {
        public var analysis: OpenRouter.FusionAnalysisResult
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallAnalysisCompletedEvent.TypeValue

        public init(analysis: OpenRouter.FusionAnalysisResult, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.analysis = analysis
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFusionCallAnalysisCompleted
        }

        private init(analysis: OpenRouter.FusionAnalysisResult, itemId: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallAnalysisCompletedEvent.TypeValue) {
            self.analysis = analysis
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FusionCallAnalysisCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallAnalysisCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallAnalysisCompleted = "response.fusion_call.analysis.completed"
    }
}
