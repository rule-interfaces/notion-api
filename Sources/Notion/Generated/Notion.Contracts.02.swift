public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Notion_Types

extension NotionContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var me: NotionContracts.API.V1.Users.Me { get }
            func get(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Notion.Failure) -> JSON
            func get(_ query: NotionContracts.API.V1.Users.Request.GetQuery) async throws(Notion.Failure) -> JSON
        }
    }
}

extension NotionContracts.API.V1.Users: HTTP.Interface {}

extension NotionContracts.API.V1.Users.GetUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/users/me")
        "v1/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension NotionContracts.API.V1.Users.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        HTTP.Query.form(NotionContracts.API.V1.Users.Request.GetQuery.self)
    }
}

extension NotionContracts.API.V1.Users {
    public enum Request {}
}

extension NotionContracts.API.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startCursor: String?
        public var pageSize: Int64?

        public init(startCursor: String? = nil, pageSize: Int64? = nil) {
            self.startCursor = startCursor
            self.pageSize = pageSize
        }
    }
}
