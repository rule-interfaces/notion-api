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

extension NotionContracts.API.V1.Blocks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Children: Children.Interface, Sendable {
        public protocol Interface {
            func get(blockId: String, _ query: NotionContracts.API.V1.Blocks.Children.Request.GetQuery) async throws(Notion.Failure) -> JSON
            func update(blockId: String, _ request: NotionContracts.API.V1.Blocks.Children.Request.Update) async throws(Notion.Failure) -> JSON
        }
    }
}

extension NotionContracts.API.V1.Blocks.Children: HTTP.Interface {}

extension NotionContracts.API.V1.Blocks.Children.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/blocks"
        \.blockId
        "children"
        HTTP.Query.form(NotionContracts.API.V1.Blocks.Children.Request.GetQuery.self)
    }
}

extension NotionContracts.API.V1.Blocks.Children.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/blocks"
        \.blockId
        "children"
        HTTP.Body.json(NotionContracts.API.V1.Blocks.Children.Request.Update.self)
    }
}

extension NotionContracts.API.V1.Blocks.Children {
    public enum Request {}
}

extension NotionContracts.API.V1.Blocks.Children.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startCursor: String?
        public var pageSize: Int32?

        public init(startCursor: String? = nil, pageSize: Int32? = nil) {
            self.startCursor = startCursor
            self.pageSize = pageSize
        }
    }
}

extension NotionContracts.API.V1.Blocks.Children.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var children: [Notion.BlockObjectRequest]
        public var after: String?

        public init(children: [Notion.BlockObjectRequest], after: String? = nil) {
            self.children = children
            self.after = after
        }
    }
}
