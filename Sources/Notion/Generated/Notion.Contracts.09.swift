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
public import Notion_Types

extension NotionContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func get(_ query: NotionContracts.API.V1.Comments.Request.GetQuery) async throws(Notion.Failure) -> JSON
            func create(_ request: NotionContracts.API.V1.Comments.Request.Create) async throws(Notion.Failure) -> JSON
        }
    }
}

extension NotionContracts.API.V1.Comments: HTTP.Interface {}

extension NotionContracts.API.V1.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/comments"
        HTTP.Query.form(NotionContracts.API.V1.Comments.Request.GetQuery.self)
    }
}

extension NotionContracts.API.V1.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/comments"
        HTTP.Body.json(NotionContracts.API.V1.Comments.Request.Create.self)
    }
}

extension NotionContracts.API.V1.Comments {
    public enum Request {}
}

extension NotionContracts.API.V1.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var blockId: String
        public var startCursor: String?
        public var pageSize: Int32?

        public init(blockId: String, startCursor: String? = nil, pageSize: Int32? = nil) {
            self.blockId = blockId
            self.startCursor = startCursor
            self.pageSize = pageSize
        }
    }
}

extension NotionContracts.API.V1.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var parent: NotionContracts.API.V1.Comments.Request.Create.Parent
        public var richText: [NotionContracts.API.V1.Comments.Request.Create.RichText]

        public init(parent: NotionContracts.API.V1.Comments.Request.Create.Parent, richText: [NotionContracts.API.V1.Comments.Request.Create.RichText]) {
            self.parent = parent
            self.richText = richText
        }
    }
}

extension NotionContracts.API.V1.Comments.Request.Create.RichText {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}

extension NotionContracts.API.V1.Comments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var pageId: String

        public init(pageId: String) {
            self.pageId = pageId
        }
    }
}

extension NotionContracts.API.V1.Comments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RichText: Hashable, Sendable, JSON.Coded {
        public var text: NotionContracts.API.V1.Comments.Request.Create.RichText.Text

        public init(text: NotionContracts.API.V1.Comments.Request.Create.RichText.Text) {
            self.text = text
        }
    }
}
