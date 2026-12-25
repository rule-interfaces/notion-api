public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Notion.API.V1.Pages {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Markdown: Markdown.Interface, Sendable {
        public protocol Interface {
            func get(pageId: String, _ query: Notion.API.V1.Pages.Markdown.Request.GetQuery) async throws(Notion.Failure) -> Notion.API.V1.Pages.Markdown.Reply.Get
            func update(pageId: String, _ request: Notion.API.V1.Pages.Markdown.Request.Update) async throws(Notion.Failure) -> Notion.API.V1.Pages.Markdown.Reply.Update
        }
    }
}

extension Notion.API.V1.Pages.Markdown: HTTP.Interface {}

extension Notion.API.V1.Pages.Markdown.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pages"
        \.pageId
        "markdown"
        HTTP.Query.form(Notion.API.V1.Pages.Markdown.Request.GetQuery.self)
    }
}

extension Notion.API.V1.Pages.Markdown.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/pages"
        \.pageId
        "markdown"
        HTTP.Body.json(Notion.API.V1.Pages.Markdown.Request.Update.self)
    }
}

extension Notion.API.V1.Pages.Markdown {
    public enum Request {}
}

extension Notion.API.V1.Pages.Markdown.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeTranscript: Bool?

        public init(includeTranscript: Bool? = nil) {
            self.includeTranscript = includeTranscript
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: Notion.API.V1.Pages.Markdown.Request.Update.TypeValue
        public var replaceContent: Notion.API.V1.Pages.Markdown.Request.Update.ReplaceContent?
        public var updateContent: Notion.API.V1.Pages.Markdown.Request.Update.UpdateContent?
        public var insertContent: Notion.API.V1.Pages.Markdown.Request.Update.InsertContent?
        public var replaceContentRange: Notion.API.V1.Pages.Markdown.Request.Update.ReplaceContentRange?

        public init(
            type: Notion.API.V1.Pages.Markdown.Request.Update.TypeValue,
            replaceContent: Notion.API.V1.Pages.Markdown.Request.Update.ReplaceContent? = nil,
            updateContent: Notion.API.V1.Pages.Markdown.Request.Update.UpdateContent? = nil,
            insertContent: Notion.API.V1.Pages.Markdown.Request.Update.InsertContent? = nil,
            replaceContentRange: Notion.API.V1.Pages.Markdown.Request.Update.ReplaceContentRange? = nil
        ) {
            self.type = type
            self.replaceContent = replaceContent
            self.updateContent = updateContent
            self.insertContent = insertContent
            self.replaceContentRange = replaceContentRange
        }
    }
}

extension Notion.API.V1.Pages.Markdown {
    public enum Reply {}
}

extension Notion.API.V1.Pages.Markdown.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var markdown: String?
        public var truncated: Bool?
        public var unknownBlockIds: [String]?

        public init(object: String? = nil, id: String? = nil, markdown: String? = nil, truncated: Bool? = nil, unknownBlockIds: [String]? = nil) {
            self.object = object
            self.id = id
            self.markdown = markdown
            self.truncated = truncated
            self.unknownBlockIds = unknownBlockIds
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var markdown: String?
        public var truncated: Bool?
        public var unknownBlockIds: [String]?

        public init(object: String? = nil, id: String? = nil, markdown: String? = nil, truncated: Bool? = nil, unknownBlockIds: [String]? = nil) {
            self.object = object
            self.id = id
            self.markdown = markdown
            self.truncated = truncated
            self.unknownBlockIds = unknownBlockIds
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update.UpdateContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentUpdates: Hashable, Sendable, JSON.Coded {
        public var oldStr: String
        public var newStr: String
        public var replaceAllMatches: Bool?

        public init(oldStr: String, newStr: String, replaceAllMatches: Bool? = nil) {
            self.oldStr = oldStr
            self.newStr = newStr
            self.replaceAllMatches = replaceAllMatches
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update.InsertContent.Position {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case start
        case end
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "start": .start
                case "end": .end
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .start: "start"
            case .end: "end"
            case .other(let value): value
            }
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update.InsertContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Position: Hashable, Sendable, JSON.Coded {
        public var type: Notion.API.V1.Pages.Markdown.Request.Update.InsertContent.Position.TypeValue?

        public init(type: Notion.API.V1.Pages.Markdown.Request.Update.InsertContent.Position.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case replaceContent
        case updateContent
        case insertContent
        case replaceContentRange
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "replace_content": .replaceContent
                case "update_content": .updateContent
                case "insert_content": .insertContent
                case "replace_content_range": .replaceContentRange
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .replaceContent: "replace_content"
            case .updateContent: "update_content"
            case .insertContent: "insert_content"
            case .replaceContentRange: "replace_content_range"
            case .other(let value): value
            }
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceContent: Hashable, Sendable, JSON.Coded {
        public var newStr: String
        public var allowDeletingContent: Bool?

        public init(newStr: String, allowDeletingContent: Bool? = nil) {
            self.newStr = newStr
            self.allowDeletingContent = allowDeletingContent
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContent: Hashable, Sendable, JSON.Coded {
        public var contentUpdates: [Notion.API.V1.Pages.Markdown.Request.Update.UpdateContent.ContentUpdates]
        public var allowDeletingContent: Bool?

        public init(contentUpdates: [Notion.API.V1.Pages.Markdown.Request.Update.UpdateContent.ContentUpdates], allowDeletingContent: Bool? = nil) {
            self.contentUpdates = contentUpdates
            self.allowDeletingContent = allowDeletingContent
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertContent: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var after: String?
        public var position: Notion.API.V1.Pages.Markdown.Request.Update.InsertContent.Position?

        public init(content: String, after: String? = nil, position: Notion.API.V1.Pages.Markdown.Request.Update.InsertContent.Position? = nil) {
            self.content = content
            self.after = after
            self.position = position
        }
    }
}

extension Notion.API.V1.Pages.Markdown.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceContentRange: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var contentRange: String
        public var allowDeletingContent: Bool?

        public init(content: String, contentRange: String, allowDeletingContent: Bool? = nil) {
            self.content = content
            self.contentRange = contentRange
            self.allowDeletingContent = allowDeletingContent
        }
    }
}
