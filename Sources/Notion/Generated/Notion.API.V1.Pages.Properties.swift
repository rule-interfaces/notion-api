public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Notion.API.V1.Pages {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func get(pageId: String, propertyId: String, _ query: Notion.API.V1.Pages.Properties.Request.GetQuery) async throws(Notion.Failure) -> JSON
        }
    }
}

extension Notion.API.V1.Pages.Properties: HTTP.Interface {}

extension Notion.API.V1.Pages.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pages"
        \.pageId
        "properties"
        \.propertyId
        HTTP.Query.form(Notion.API.V1.Pages.Properties.Request.GetQuery.self)
    }
}

extension Notion.API.V1.Pages.Properties {
    public enum Request {}
}

extension Notion.API.V1.Pages.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var startCursor: String?

        public init(pageSize: Int64? = nil, startCursor: String? = nil) {
            self.pageSize = pageSize
            self.startCursor = startCursor
        }
    }
}
