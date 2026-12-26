public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthJwks: Hashable, Sendable, JSON.Coded {
        public var keys: [OpenRouter.OAuthJwks.Keys]

        public init(keys: [OpenRouter.OAuthJwks.Keys]) {
            self.keys = keys
        }
    }
}

extension OpenRouter.OAuthJwks.Keys.Alg {
    public var description: String { rawValue }
}

extension OpenRouter.OAuthJwks.Keys.Crv {
    public var description: String { rawValue }
}

extension OpenRouter.OAuthJwks.Keys.Kty {
    public var description: String { rawValue }
}

extension OpenRouter.OAuthJwks.Keys.Use {
    public var description: String { rawValue }
}

extension OpenRouter.OAuthJwks.Keys {
    public enum Alg: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case es256 = "ES256"
    }
}

extension OpenRouter.OAuthJwks.Keys {
    public enum Crv: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case p256 = "P-256"
    }
}

extension OpenRouter.OAuthJwks.Keys {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ec = "EC"
    }
}

extension OpenRouter.OAuthJwks.Keys {
    public enum Use: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sig
    }
}

extension OpenRouter.OAuthJwks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public let alg: OpenRouter.OAuthJwks.Keys.Alg
        public let crv: OpenRouter.OAuthJwks.Keys.Crv
        public var kid: String
        public let kty: OpenRouter.OAuthJwks.Keys.Kty
        public let use: OpenRouter.OAuthJwks.Keys.Use
        public var x: String
        public var y: String

        public init(kid: String, x: String, y: String) {
            self.kid = kid
            self.x = x
            self.y = y
            self.alg = .es256
            self.crv = .p256
            self.kty = .ec
            self.use = .sig
        }

        private init(
            alg: OpenRouter.OAuthJwks.Keys.Alg,
            crv: OpenRouter.OAuthJwks.Keys.Crv,
            kid: String,
            kty: OpenRouter.OAuthJwks.Keys.Kty,
            use: OpenRouter.OAuthJwks.Keys.Use,
            x: String,
            y: String
        ) {
            self.alg = alg
            self.crv = crv
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x = x
            self.y = y
        }
    }
}
