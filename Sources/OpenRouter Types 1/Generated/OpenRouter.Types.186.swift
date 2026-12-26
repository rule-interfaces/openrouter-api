public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionCallAnalysisInProgressEvent: Hashable, Sendable, JSON.Coded {
        public var analystModel: String
        public var itemId: String
        public var judgeModel: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.FusionCallAnalysisInProgressEvent.TypeValue

        public init(analystModel: String, itemId: String, judgeModel: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.analystModel = analystModel
            self.itemId = itemId
            self.judgeModel = judgeModel
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseFusionCallAnalysisInProgress
        }

        private init(analystModel: String, itemId: String, judgeModel: String, outputIndex: Int64, sequenceNumber: Int64, type: OpenRouter.FusionCallAnalysisInProgressEvent.TypeValue) {
            self.analystModel = analystModel
            self.itemId = itemId
            self.judgeModel = judgeModel
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.FusionCallAnalysisInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionCallAnalysisInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFusionCallAnalysisInProgress = "response.fusion_call.analysis.in_progress"
    }
}
