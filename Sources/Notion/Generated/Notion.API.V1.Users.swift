public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Notion.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var me: Notion.API.V1.Users.Me { get }
            func get(userId: String) async throws(Notion.Failure) -> JSON
            func get(_ query: Notion.API.V1.Users.Request.GetQueryQuery) async throws(Notion.Failure) -> JSON
        }
    }
}

extension Notion.API.V1.Users: HTTP.Interface {}

extension Notion.API.V1.Users.GetUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
    }
}

extension Notion.API.V1.Users.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        HTTP.Query.form(Notion.API.V1.Users.Request.GetQueryQuery.self)
    }
}

extension Notion.API.V1.Users {
    public enum Request {}
}

extension Notion.API.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var startCursor: String?
        public var pageSize: Int64?

        public init(startCursor: String? = nil, pageSize: Int64? = nil) {
            self.startCursor = startCursor
            self.pageSize = pageSize
        }
    }
}
