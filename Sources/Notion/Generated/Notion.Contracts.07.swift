public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Notion_Types

extension NotionContracts.API.V1.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Markdown: Markdown.Interface, Sendable {
        public protocol Interface {
            func get(pageId: String, _ query: NotionContracts.API.V1.Pages.Markdown.Request.GetQuery) async throws(Notion.Failure) -> NotionContracts.API.V1.Pages.Markdown.Reply.Get
            func update(pageId: String, _ request: NotionContracts.API.V1.Pages.Markdown.Request.Update) async throws(Notion.Failure) -> NotionContracts.API.V1.Pages.Markdown.Reply.Update
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown: HTTP.Interface {}

extension NotionContracts.API.V1.Pages.Markdown.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pages"
        \.pageId
        "markdown"
        HTTP.Query.form(NotionContracts.API.V1.Pages.Markdown.Request.GetQuery.self)
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/pages"
        \.pageId
        "markdown"
        HTTP.Body.json(NotionContracts.API.V1.Pages.Markdown.Request.Update.self)
    }
}

extension NotionContracts.API.V1.Pages.Markdown {
    public enum Request {}
}

extension NotionContracts.API.V1.Pages.Markdown.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeTranscript: Bool?

        public init(includeTranscript: Bool? = nil) {
            self.includeTranscript = includeTranscript
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: NotionContracts.API.V1.Pages.Markdown.Request.Update.TypeValue
        public var replaceContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContent?
        public var updateContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent?
        public var insertContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent?
        public var replaceContentRange: NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContentRange?

        public init(
            type: NotionContracts.API.V1.Pages.Markdown.Request.Update.TypeValue,
            replaceContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContent? = nil,
            updateContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent? = nil,
            insertContent: NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent? = nil,
            replaceContentRange: NotionContracts.API.V1.Pages.Markdown.Request.Update.ReplaceContentRange? = nil
        ) {
            self.type = type
            self.replaceContent = replaceContent
            self.updateContent = updateContent
            self.insertContent = insertContent
            self.replaceContentRange = replaceContentRange
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown {
    public enum Reply {}
}

extension NotionContracts.API.V1.Pages.Markdown.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var markdown: String?
        public var truncated: Bool?
        public var unknownBlockIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            object: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            markdown: String? = nil,
            truncated: Bool? = nil,
            unknownBlockIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.object = object
            self.id = id
            self.markdown = markdown
            self.truncated = truncated
            self.unknownBlockIds = unknownBlockIds
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var markdown: String?
        public var truncated: Bool?
        public var unknownBlockIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            object: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            markdown: String? = nil,
            truncated: Bool? = nil,
            unknownBlockIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.object = object
            self.id = id
            self.markdown = markdown
            self.truncated = truncated
            self.unknownBlockIds = unknownBlockIds
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update.TypeValue {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replaceContent: "replace_content"
        case .updateContent: "update_content"
        case .insertContent: "insert_content"
        case .replaceContentRange: "replace_content_range"
        case .other(let value): value
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent {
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

extension NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "start": .start
            case "end": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "start"
        case .end: "end"
        case .other(let value): value
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case end
        case other(String)
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Position: Hashable, Sendable, JSON.Coded {
        public var type: NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position.TypeValue?

        public init(type: NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replaceContent
        case updateContent
        case insertContent
        case replaceContentRange
        case other(String)
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update {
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

extension NotionContracts.API.V1.Pages.Markdown.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContent: Hashable, Sendable, JSON.Coded {
        public var contentUpdates: [NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent.ContentUpdates]
        public var allowDeletingContent: Bool?

        public init(contentUpdates: [NotionContracts.API.V1.Pages.Markdown.Request.Update.UpdateContent.ContentUpdates], allowDeletingContent: Bool? = nil) {
            self.contentUpdates = contentUpdates
            self.allowDeletingContent = allowDeletingContent
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertContent: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var after: String?
        public var position: NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position?

        public init(content: String, after: String? = nil, position: NotionContracts.API.V1.Pages.Markdown.Request.Update.InsertContent.Position? = nil) {
            self.content = content
            self.after = after
            self.position = position
        }
    }
}

extension NotionContracts.API.V1.Pages.Markdown.Request.Update {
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
