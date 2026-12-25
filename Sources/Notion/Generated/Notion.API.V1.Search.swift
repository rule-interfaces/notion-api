public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Notion.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Notion.API.V1.Search.Request.Create) async throws(Notion.Failure) -> JSON
        }
    }
}

extension Notion.API.V1.Search: HTTP.Interface {}

extension Notion.API.V1.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/search"
        HTTP.Body.json(Notion.API.V1.Search.Request.Create.self)
    }
}

extension Notion.API.V1.Search {
    public enum Request {}
}

extension Notion.API.V1.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var sort: Notion.API.V1.Search.Request.Create.Sort?
        public var filter: Notion.API.V1.Search.Request.Create.Filter?
        public var startCursor: String?
        public var pageSize: Int64?

        public init(
            query: String? = nil,
            sort: Notion.API.V1.Search.Request.Create.Sort? = nil,
            filter: Notion.API.V1.Search.Request.Create.Filter? = nil,
            startCursor: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.query = query
            self.sort = sort
            self.filter = filter
            self.startCursor = startCursor
            self.pageSize = pageSize
        }
    }
}

extension Notion.API.V1.Search.Request.Create.Filter {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case page
        case dataSource
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "page": .page
                case "data_source": .dataSource
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .page: "page"
            case .dataSource: "data_source"
            case .other(let value): value
            }
        }
    }
}

extension Notion.API.V1.Search.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sort: Hashable, Sendable, JSON.Coded {
        public var direction: String?
        public var timestamp: String?

        public init(direction: String? = nil, timestamp: String? = nil) {
            self.direction = direction
            self.timestamp = timestamp
        }
    }
}

extension Notion.API.V1.Search.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var value: Notion.API.V1.Search.Request.Create.Filter.Value?
        public var property: String?

        public init(value: Notion.API.V1.Search.Request.Create.Filter.Value? = nil, property: String? = nil) {
            self.value = value
            self.property = property
        }
    }
}
