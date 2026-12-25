public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Notion.API.V1.DataSources {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func get(dataSourceId: String, _ query: Notion.API.V1.DataSources.Templates.Request.GetQuery) async throws(Notion.Failure) -> JSON
        }
    }
}

extension Notion.API.V1.DataSources.Templates: HTTP.Interface {}

extension Notion.API.V1.DataSources.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/data_sources"
        \.dataSourceId
        "templates"
        HTTP.Query.form(Notion.API.V1.DataSources.Templates.Request.GetQuery.self)
    }
}

extension Notion.API.V1.DataSources.Templates {
    public enum Request {}
}

extension Notion.API.V1.DataSources.Templates.Request {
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
