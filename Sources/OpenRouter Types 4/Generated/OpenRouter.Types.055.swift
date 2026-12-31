import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerfLast30mByWorkload: Hashable, Sendable, JSON.Coded {
        @Named("3d_generation")
        public var _3DGeneration: OpenRouter.ThreeDGeneration?
        public var decisions: OpenRouter.Decisions?
        public var embeddings: OpenRouter.Embeddings?
        public var extractions: OpenRouter.Extractions?
        public var imageGeneration: OpenRouter.ImageGeneration?
        public var realtime: OpenRouter.Realtime?
        public var rerank: OpenRouter.Rerank?
        public var stt: OpenRouter.STT?
        public var textGeneration: OpenRouter.TextGeneration?
        public var tts: OpenRouter.TTS?
        public var unknown: OpenRouter.Unknown?
        public var videoGeneration: OpenRouter.VideoGeneration?

        @inline(never)
        public init(
            _3DGeneration: OpenRouter.ThreeDGeneration? = nil,
            decisions: OpenRouter.Decisions? = nil,
            embeddings: OpenRouter.Embeddings? = nil,
            extractions: OpenRouter.Extractions? = nil,
            imageGeneration: OpenRouter.ImageGeneration? = nil,
            realtime: OpenRouter.Realtime? = nil,
            rerank: OpenRouter.Rerank? = nil,
            stt: OpenRouter.STT? = nil,
            textGeneration: OpenRouter.TextGeneration? = nil,
            tts: OpenRouter.TTS? = nil,
            unknown: OpenRouter.Unknown? = nil,
            videoGeneration: OpenRouter.VideoGeneration? = nil
        ) {
            self._3DGeneration = _3DGeneration
            self.decisions = decisions
            self.embeddings = embeddings
            self.extractions = extractions
            self.imageGeneration = imageGeneration
            self.realtime = realtime
            self.rerank = rerank
            self.stt = stt
            self.textGeneration = textGeneration
            self.tts = tts
            self.unknown = unknown
            self.videoGeneration = videoGeneration
        }
    }
}
