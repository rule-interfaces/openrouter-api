import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("01ai")
        public var _01Ai: JSON?
        public var ai21: JSON?
        @Named("aion-labs")
        public var aionLabs: JSON?
        public var akashml: JSON?
        public var alchemy: JSON?
        public var alibaba: JSON?
        @Named("amazon-bedrock")
        public var amazonBedrock: JSON?
        @Named("amazon-bedrock/claude-on-aws")
        public var amazonBedrockClaudeOnAws: JSON?
        @Named("amazon-nova")
        public var amazonNova: JSON?
        public var ambient: JSON?
        public var antdigital: JSON?
        public var anthropic: JSON?
        @Named("anthropic/2")
        public var anthropic2: JSON?
        public var anyscale: JSON?
        @Named("arcee-ai")
        public var arceeAi: JSON?
        public var assemblyai: JSON?
        @Named("atlas-cloud")
        public var atlasCloud: JSON?
        public var atoma: JSON?
        public var avian: JSON?
        public var azure: JSON?
        public var baidu: JSON?
        public var baseten: JSON?
        @Named("black-forest-labs")
        public var blackForestLabs: JSON?
        public var byteplus: JSON?
        public var celeris: JSON?
        public var centml: JSON?
        public var cerebras: JSON?
        public var chutes: JSON?
        public var cirrascale: JSON?
        public var clarifai: JSON?
        @Named("claude-on-aws")
        public var claudeOnAws: JSON?
        public var cloudflare: JSON?
        public var cohere: JSON?
        @Named("confidential-ai")
        public var confidentialAi: JSON?
        public var coreweave: JSON?
        public var cosine: JSON?
        public var crofai: JSON?
        public var crucible: JSON?
        public var crusoe: JSON?
        public var darkbloom: JSON?
        public var databricks: JSON?
        public var decart: JSON?
        public var deepgram: JSON?
        public var deepinfra: JSON?
        public var deepseek: JSON?
        public var dekallm: JSON?
        public var digitalocean: JSON?
        public var doubleword: JSON?
        public var elevenlabs: JSON?
        public var enfer: JSON?
        @Named("fake-provider")
        public var fakeProvider: JSON?
        public var fal: JSON?
        public var featherless: JSON?
        public var fireworks: JSON?
        @Named("fish-audio")
        public var fishAudio: JSON?
        public var friendli: JSON?
        public var gmicloud: JSON?
        @Named("google-ai-studio")
        public var googleAiStudio: JSON?
        @Named("google-vertex")
        public var googleVertex: JSON?
        public var gopomelo: JSON?
        public var groq: JSON?
        public var heygen: JSON?
        public var huggingface: JSON?
        public var hyperbolic: JSON?
        @Named("hyperbolic-quantized")
        public var hyperbolicQuantized: JSON?
        public var inception: JSON?
        public var inceptron: JSON?
        @Named("inferact-vllm")
        public var inferactVllm: JSON?
        @Named("inference-net")
        public var inferenceNet: JSON?
        public var infermatic: JSON?
        public var inflection: JSON?
        public var inocloud: JSON?
        public var inworld: JSON?
        @Named("io-net")
        public var ioNet: JSON?
        public var ionstream: JSON?
        public var juice: JSON?
        public var klusterai: JSON?
        public var krea: JSON?
        public var kt: JSON?
        public var lambda: JSON?
        public var langchain: JSON?
        public var lepton: JSON?
        public var liquid: JSON?
        public var lynn: JSON?
        @Named("lynn-private")
        public var lynnPrivate: JSON?
        public var makora: JSON?
        public var mancer: JSON?
        @Named("mancer-old")
        public var mancerOld: JSON?
        public var mara: JSON?
        public var meta: JSON?
        public var minimax: JSON?
        public var mistral: JSON?
        public var modal: JSON?
        public var modelrun: JSON?
        public var modular: JSON?
        public var moonshotai: JSON?
        public var morph: JSON?
        public var ncompass: JSON?
        @Named("near-ai")
        public var nearAi: JSON?
        public var nebius: JSON?
        @Named("nex-agi")
        public var nexAgi: JSON?
        public var nextbit: JSON?
        public var nineteen: JSON?
        public var novita: JSON?
        public var nscale: JSON?
        public var nvidia: JSON?
        public var octoai: JSON?
        public var ollama: JSON?
        @Named("open-inference")
        public var openInference: JSON?
        public var openai: JSON?
        public var ornn: JSON?
        public var parallel: JSON?
        public var parasail: JSON?
        @Named("pareto-alpha")
        public var paretoAlpha: JSON?
        @Named("pareto-inference")
        public var paretoInference: JSON?
        @Named("particle-ai")
        public var particleAi: JSON?
        @Named("pearl-research")
        public var pearlResearch: JSON?
        public var perceptron: JSON?
        public var perplexity: JSON?
        public var phala: JSON?
        public var poolside: JSON?
        public var primalabs: JSON?
        public var primeintellect: JSON?
        public var quiver: JSON?
        public var recraft: JSON?
        public var recursal: JSON?
        public var recursive: JSON?
        public var reflection: JSON?
        public var reka: JSON?
        public var relace: JSON?
        public var replicate: JSON?
        public var respan: JSON?
        public var river: JSON?
        public var runway: JSON?
        @Named("sail-research")
        public var sailResearch: JSON?
        public var sakana: JSON?
        @Named("sakana-ai")
        public var sakanaAi: JSON?
        public var sambanova: JSON?
        @Named("sambanova-cloaked")
        public var sambanovaCloaked: JSON?
        public var scaledown: JSON?
        public var seed: JSON?
        @Named("sf-compute")
        public var sfCompute: JSON?
        public var siliconflow: JSON?
        public var sourceful: JSON?
        public var speechify: JSON?
        public var stealth: JSON?
        public var stepfun: JSON?
        public var streamlake: JSON?
        public var subquadratic: JSON?
        public var switchpoint: JSON?
        public var targon: JSON?
        public var tencent: JSON?
        public var tenstorrent: JSON?
        public var thinkingmachines: JSON?
        public var tinfoil: JSON?
        public var together: JSON?
        @Named("together-lite")
        public var togetherLite: JSON?
        public var typesafe: JSON?
        public var ubicloud: JSON?
        public var unbiased: JSON?
        public var upstage: JSON?
        public var venice: JSON?
        public var voyageai: JSON?
        public var wafer: JSON?
        public var wandb: JSON?
        @Named("wandb-legacy")
        public var wandbLegacy: JSON?
        public var xai: JSON?
        public var xiaomi: JSON?
        @Named("z-ai")
        public var zAi: JSON?

        @inline(never)
        public init(
            _01Ai: JSON? = nil,
            ai21: JSON? = nil,
            aionLabs: JSON? = nil,
            akashml: JSON? = nil,
            alchemy: JSON? = nil,
            alibaba: JSON? = nil,
            amazonBedrock: JSON? = nil,
            amazonBedrockClaudeOnAws: JSON? = nil,
            amazonNova: JSON? = nil,
            ambient: JSON? = nil,
            antdigital: JSON? = nil,
            anthropic: JSON? = nil,
            anthropic2: JSON? = nil,
            anyscale: JSON? = nil,
            arceeAi: JSON? = nil,
            assemblyai: JSON? = nil,
            atlasCloud: JSON? = nil,
            atoma: JSON? = nil,
            avian: JSON? = nil,
            azure: JSON? = nil,
            baidu: JSON? = nil,
            baseten: JSON? = nil,
            blackForestLabs: JSON? = nil,
            byteplus: JSON? = nil,
            celeris: JSON? = nil,
            centml: JSON? = nil,
            cerebras: JSON? = nil,
            chutes: JSON? = nil,
            cirrascale: JSON? = nil,
            clarifai: JSON? = nil,
            claudeOnAws: JSON? = nil,
            cloudflare: JSON? = nil,
            cohere: JSON? = nil,
            confidentialAi: JSON? = nil,
            coreweave: JSON? = nil,
            cosine: JSON? = nil,
            crofai: JSON? = nil,
            crucible: JSON? = nil,
            crusoe: JSON? = nil,
            darkbloom: JSON? = nil,
            databricks: JSON? = nil,
            decart: JSON? = nil,
            deepgram: JSON? = nil,
            deepinfra: JSON? = nil,
            deepseek: JSON? = nil,
            dekallm: JSON? = nil,
            digitalocean: JSON? = nil,
            doubleword: JSON? = nil,
            elevenlabs: JSON? = nil,
            enfer: JSON? = nil,
            fakeProvider: JSON? = nil,
            fal: JSON? = nil,
            featherless: JSON? = nil,
            fireworks: JSON? = nil,
            fishAudio: JSON? = nil,
            friendli: JSON? = nil,
            gmicloud: JSON? = nil,
            googleAiStudio: JSON? = nil,
            googleVertex: JSON? = nil,
            gopomelo: JSON? = nil,
            groq: JSON? = nil,
            heygen: JSON? = nil,
            huggingface: JSON? = nil,
            hyperbolic: JSON? = nil,
            hyperbolicQuantized: JSON? = nil,
            inception: JSON? = nil,
            inceptron: JSON? = nil,
            inferactVllm: JSON? = nil,
            inferenceNet: JSON? = nil,
            infermatic: JSON? = nil,
            inflection: JSON? = nil,
            inocloud: JSON? = nil,
            inworld: JSON? = nil,
            ioNet: JSON? = nil,
            ionstream: JSON? = nil,
            juice: JSON? = nil,
            klusterai: JSON? = nil,
            krea: JSON? = nil,
            kt: JSON? = nil,
            lambda: JSON? = nil,
            langchain: JSON? = nil,
            lepton: JSON? = nil,
            liquid: JSON? = nil,
            lynn: JSON? = nil,
            lynnPrivate: JSON? = nil,
            makora: JSON? = nil,
            mancer: JSON? = nil,
            mancerOld: JSON? = nil,
            mara: JSON? = nil,
            meta: JSON? = nil,
            minimax: JSON? = nil,
            mistral: JSON? = nil,
            modal: JSON? = nil,
            modelrun: JSON? = nil,
            modular: JSON? = nil,
            moonshotai: JSON? = nil,
            morph: JSON? = nil,
            ncompass: JSON? = nil,
            nearAi: JSON? = nil,
            nebius: JSON? = nil,
            nexAgi: JSON? = nil,
            nextbit: JSON? = nil,
            nineteen: JSON? = nil,
            novita: JSON? = nil,
            nscale: JSON? = nil,
            nvidia: JSON? = nil,
            octoai: JSON? = nil,
            ollama: JSON? = nil,
            openInference: JSON? = nil,
            openai: JSON? = nil,
            ornn: JSON? = nil,
            parallel: JSON? = nil,
            parasail: JSON? = nil,
            paretoAlpha: JSON? = nil,
            paretoInference: JSON? = nil,
            particleAi: JSON? = nil,
            pearlResearch: JSON? = nil,
            perceptron: JSON? = nil,
            perplexity: JSON? = nil,
            phala: JSON? = nil,
            poolside: JSON? = nil,
            primalabs: JSON? = nil,
            primeintellect: JSON? = nil,
            quiver: JSON? = nil,
            recraft: JSON? = nil,
            recursal: JSON? = nil,
            recursive: JSON? = nil,
            reflection: JSON? = nil,
            reka: JSON? = nil,
            relace: JSON? = nil,
            replicate: JSON? = nil,
            respan: JSON? = nil,
            river: JSON? = nil,
            runway: JSON? = nil,
            sailResearch: JSON? = nil,
            sakana: JSON? = nil,
            sakanaAi: JSON? = nil,
            sambanova: JSON? = nil,
            sambanovaCloaked: JSON? = nil,
            scaledown: JSON? = nil,
            seed: JSON? = nil,
            sfCompute: JSON? = nil,
            siliconflow: JSON? = nil,
            sourceful: JSON? = nil,
            speechify: JSON? = nil,
            stealth: JSON? = nil,
            stepfun: JSON? = nil,
            streamlake: JSON? = nil,
            subquadratic: JSON? = nil,
            switchpoint: JSON? = nil,
            targon: JSON? = nil,
            tencent: JSON? = nil,
            tenstorrent: JSON? = nil,
            thinkingmachines: JSON? = nil,
            tinfoil: JSON? = nil,
            together: JSON? = nil,
            togetherLite: JSON? = nil,
            typesafe: JSON? = nil,
            ubicloud: JSON? = nil,
            unbiased: JSON? = nil,
            upstage: JSON? = nil,
            venice: JSON? = nil,
            voyageai: JSON? = nil,
            wafer: JSON? = nil,
            wandb: JSON? = nil,
            wandbLegacy: JSON? = nil,
            xai: JSON? = nil,
            xiaomi: JSON? = nil,
            zAi: JSON? = nil
        ) {
            self._01Ai = _01Ai
            self.ai21 = ai21
            self.aionLabs = aionLabs
            self.akashml = akashml
            self.alchemy = alchemy
            self.alibaba = alibaba
            self.amazonBedrock = amazonBedrock
            self.amazonBedrockClaudeOnAws = amazonBedrockClaudeOnAws
            self.amazonNova = amazonNova
            self.ambient = ambient
            self.antdigital = antdigital
            self.anthropic = anthropic
            self.anthropic2 = anthropic2
            self.anyscale = anyscale
            self.arceeAi = arceeAi
            self.assemblyai = assemblyai
            self.atlasCloud = atlasCloud
            self.atoma = atoma
            self.avian = avian
            self.azure = azure
            self.baidu = baidu
            self.baseten = baseten
            self.blackForestLabs = blackForestLabs
            self.byteplus = byteplus
            self.celeris = celeris
            self.centml = centml
            self.cerebras = cerebras
            self.chutes = chutes
            self.cirrascale = cirrascale
            self.clarifai = clarifai
            self.claudeOnAws = claudeOnAws
            self.cloudflare = cloudflare
            self.cohere = cohere
            self.confidentialAi = confidentialAi
            self.coreweave = coreweave
            self.cosine = cosine
            self.crofai = crofai
            self.crucible = crucible
            self.crusoe = crusoe
            self.darkbloom = darkbloom
            self.databricks = databricks
            self.decart = decart
            self.deepgram = deepgram
            self.deepinfra = deepinfra
            self.deepseek = deepseek
            self.dekallm = dekallm
            self.digitalocean = digitalocean
            self.doubleword = doubleword
            self.elevenlabs = elevenlabs
            self.enfer = enfer
            self.fakeProvider = fakeProvider
            self.fal = fal
            self.featherless = featherless
            self.fireworks = fireworks
            self.fishAudio = fishAudio
            self.friendli = friendli
            self.gmicloud = gmicloud
            self.googleAiStudio = googleAiStudio
            self.googleVertex = googleVertex
            self.gopomelo = gopomelo
            self.groq = groq
            self.heygen = heygen
            self.huggingface = huggingface
            self.hyperbolic = hyperbolic
            self.hyperbolicQuantized = hyperbolicQuantized
            self.inception = inception
            self.inceptron = inceptron
            self.inferactVllm = inferactVllm
            self.inferenceNet = inferenceNet
            self.infermatic = infermatic
            self.inflection = inflection
            self.inocloud = inocloud
            self.inworld = inworld
            self.ioNet = ioNet
            self.ionstream = ionstream
            self.juice = juice
            self.klusterai = klusterai
            self.krea = krea
            self.kt = kt
            self.lambda = lambda
            self.langchain = langchain
            self.lepton = lepton
            self.liquid = liquid
            self.lynn = lynn
            self.lynnPrivate = lynnPrivate
            self.makora = makora
            self.mancer = mancer
            self.mancerOld = mancerOld
            self.mara = mara
            self.meta = meta
            self.minimax = minimax
            self.mistral = mistral
            self.modal = modal
            self.modelrun = modelrun
            self.modular = modular
            self.moonshotai = moonshotai
            self.morph = morph
            self.ncompass = ncompass
            self.nearAi = nearAi
            self.nebius = nebius
            self.nexAgi = nexAgi
            self.nextbit = nextbit
            self.nineteen = nineteen
            self.novita = novita
            self.nscale = nscale
            self.nvidia = nvidia
            self.octoai = octoai
            self.ollama = ollama
            self.openInference = openInference
            self.openai = openai
            self.ornn = ornn
            self.parallel = parallel
            self.parasail = parasail
            self.paretoAlpha = paretoAlpha
            self.paretoInference = paretoInference
            self.particleAi = particleAi
            self.pearlResearch = pearlResearch
            self.perceptron = perceptron
            self.perplexity = perplexity
            self.phala = phala
            self.poolside = poolside
            self.primalabs = primalabs
            self.primeintellect = primeintellect
            self.quiver = quiver
            self.recraft = recraft
            self.recursal = recursal
            self.recursive = recursive
            self.reflection = reflection
            self.reka = reka
            self.relace = relace
            self.replicate = replicate
            self.respan = respan
            self.river = river
            self.runway = runway
            self.sailResearch = sailResearch
            self.sakana = sakana
            self.sakanaAi = sakanaAi
            self.sambanova = sambanova
            self.sambanovaCloaked = sambanovaCloaked
            self.scaledown = scaledown
            self.seed = seed
            self.sfCompute = sfCompute
            self.siliconflow = siliconflow
            self.sourceful = sourceful
            self.speechify = speechify
            self.stealth = stealth
            self.stepfun = stepfun
            self.streamlake = streamlake
            self.subquadratic = subquadratic
            self.switchpoint = switchpoint
            self.targon = targon
            self.tencent = tencent
            self.tenstorrent = tenstorrent
            self.thinkingmachines = thinkingmachines
            self.tinfoil = tinfoil
            self.together = together
            self.togetherLite = togetherLite
            self.typesafe = typesafe
            self.ubicloud = ubicloud
            self.unbiased = unbiased
            self.upstage = upstage
            self.venice = venice
            self.voyageai = voyageai
            self.wafer = wafer
            self.wandb = wandb
            self.wandbLegacy = wandbLegacy
            self.xai = xai
            self.xiaomi = xiaomi
            self.zAi = zAi
        }
    }
}
