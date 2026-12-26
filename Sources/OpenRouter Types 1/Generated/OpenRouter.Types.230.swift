public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatFileAnnotation: Hashable, Sendable, JSON.Coded {
        public var file: OpenRouter.ChatFileAnnotation.File
        public let type: OpenRouter.ChatFileAnnotation.TypeValue

        public init(file: OpenRouter.ChatFileAnnotation.File) {
            self.file = file
            self.type = .file
        }

        private init(file: OpenRouter.ChatFileAnnotation.File, type: OpenRouter.ChatFileAnnotation.TypeValue) {
            self.file = file
            self.type = type
        }
    }
}

extension OpenRouter.ChatFileAnnotation.File.Content.Text.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFileAnnotation.File.Content.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFileAnnotation.File.Content.ImageUrl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrlValue: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouter.ChatFileAnnotation.File.Content.ImageUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenRouter.ChatFileAnnotation.File.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try OpenRouter.ChatFileAnnotation.File.Content.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .imageUrl(try OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try OpenRouter.ChatFileAnnotation.File.Content.Text.coder.json(value)
                case .imageUrl(let value): try OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ChatFileAnnotation.File.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.ChatFileAnnotation.File.Content.Text.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: OpenRouter.ChatFileAnnotation.File.Content.Text.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.ChatFileAnnotation.File.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.ImageUrlValue
        public let type: OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.TypeValue

        public init(imageUrl: OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.ImageUrlValue) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.ImageUrlValue, type: OpenRouter.ChatFileAnnotation.File.Content.ImageUrl.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension OpenRouter.ChatFileAnnotation.File {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(OpenRouter.ChatFileAnnotation.File.Content.Text)
        indirect case imageUrl(OpenRouter.ChatFileAnnotation.File.Content.ImageUrl)
        case other(JSON)
    }
}

extension OpenRouter.ChatFileAnnotation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatFileAnnotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.ChatFileAnnotation.File.Content]
        public var hash: String
        public var name: String?

        public init(content: [OpenRouter.ChatFileAnnotation.File.Content], hash: String, name: String? = nil) {
            self.content = content
            self.hash = hash
            self.name = name
        }
    }
}

extension OpenRouter.ChatFileAnnotation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
