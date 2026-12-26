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
    public struct DataSources: DataSources.Interface, Sendable {
        public protocol Interface {
            var templates: NotionContracts.API.V1.DataSources.Templates { get }
            func query(
                dataSourceId: String,
                _ query: NotionContracts.API.V1.DataSources.Request.Query2,
                _ request: NotionContracts.API.V1.DataSources.Request.Query
            ) async throws(Notion.Failure) -> JSON
            func get(dataSourceId: String) async throws(Notion.Failure) -> JSON
            func update(dataSourceId: String, _ request: NotionContracts.API.V1.DataSources.Request.Update) async throws(Notion.Failure) -> JSON
            func create(_ request: NotionContracts.API.V1.DataSources.Request.Create) async throws(Notion.Failure) -> JSON
        }
    }
}

extension NotionContracts.API.V1.DataSources: HTTP.Interface {}

extension NotionContracts.API.V1.DataSources.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/data_sources"
        \.dataSourceId
        "query"
        HTTP.Query.form(NotionContracts.API.V1.DataSources.Request.Query2.self)
        HTTP.Body.json(NotionContracts.API.V1.DataSources.Request.Query.self)
    }
}

extension NotionContracts.API.V1.DataSources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/data_sources"
        \.dataSourceId
    }
}

extension NotionContracts.API.V1.DataSources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/data_sources"
        \.dataSourceId
        HTTP.Body.json(NotionContracts.API.V1.DataSources.Request.Update.self)
    }
}

extension NotionContracts.API.V1.DataSources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/data_sources"
        HTTP.Body.json(NotionContracts.API.V1.DataSources.Request.Create.self)
    }
}

extension NotionContracts.API.V1.DataSources {
    public enum Request {}
}

extension NotionContracts.API.V1.DataSources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var filterProperties: [String]?

        public init(filterProperties: [String]? = nil) {
            self.filterProperties = filterProperties
        }
    }
}

extension NotionContracts.API.V1.DataSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var filter: JSON?
        public var sorts: [Notion.SortObject]?
        public var startCursor: String?
        public var pageSize: Int64?
        public var archived: Bool?
        public var inTrash: Bool?

        public init(filter: JSON? = nil, sorts: [Notion.SortObject]? = nil, startCursor: String? = nil, pageSize: Int64? = nil, archived: Bool? = nil, inTrash: Bool? = nil) {
            self.filter = filter
            self.sorts = sorts
            self.startCursor = startCursor
            self.pageSize = pageSize
            self.archived = archived
            self.inTrash = inTrash
        }
    }
}

extension NotionContracts.API.V1.DataSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: [Notion.RichTextRequest]?
        public var description: [Notion.RichTextRequest]?
        public var properties: JSON?

        public init(title: [Notion.RichTextRequest]? = nil, description: [Notion.RichTextRequest]? = nil, properties: JSON? = nil) {
            self.title = title
            self.description = description
            self.properties = properties
        }
    }
}

extension NotionContracts.API.V1.DataSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var parent: Notion.PageIdParentRequest
        public var properties: JSON
        public var title: [Notion.RichTextRequest]?

        public init(parent: Notion.PageIdParentRequest, properties: JSON, title: [Notion.RichTextRequest]? = nil) {
            self.parent = parent
            self.properties = properties
            self.title = title
        }
    }
}
