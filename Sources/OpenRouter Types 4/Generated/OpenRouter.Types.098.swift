public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationAddedEvent: Hashable, Sendable, JSON.Coded {
        public var annotation: OpenRouter.OpenAIResponsesAnnotation
        public var annotationIndex: Int64
        public var contentIndex: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public let type: OpenRouter.AnnotationAddedEvent.TypeValue

        public init(annotation: OpenRouter.OpenAIResponsesAnnotation, annotationIndex: Int64, contentIndex: Int64, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.annotation = annotation
            self.annotationIndex = annotationIndex
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseOutputTextAnnotationAdded
        }

        private init(
            annotation: OpenRouter.OpenAIResponsesAnnotation,
            annotationIndex: Int64,
            contentIndex: Int64,
            itemId: String,
            outputIndex: Int64,
            sequenceNumber: Int64,
            type: OpenRouter.AnnotationAddedEvent.TypeValue
        ) {
            self.annotation = annotation
            self.annotationIndex = annotationIndex
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.AnnotationAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnnotationAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextAnnotationAdded = "response.output_text.annotation.added"
    }
}
