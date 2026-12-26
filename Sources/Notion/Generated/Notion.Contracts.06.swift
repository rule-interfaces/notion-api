public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Notion_Types

extension NotionContracts.API.V1.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func get(pageId: String, propertyId: String, _ query: NotionContracts.API.V1.Pages.Properties.Request.GetQuery) async throws(Notion.Failure) -> JSON
        }
    }
}

extension NotionContracts.API.V1.Pages.Properties: HTTP.Interface {}

extension NotionContracts.API.V1.Pages.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/pages"
        \.pageId
        "properties"
        \.propertyId
        HTTP.Query.form(NotionContracts.API.V1.Pages.Properties.Request.GetQuery.self)
    }
}

extension NotionContracts.API.V1.Pages.Properties {
    public enum Request {}
}

extension NotionContracts.API.V1.Pages.Properties.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int32?
        public var startCursor: String?

        public init(pageSize: Int32? = nil, startCursor: String? = nil) {
            self.pageSize = pageSize
            self.startCursor = startCursor
        }
    }
}
