public import JSON
public import JSON_Macros

extension Notion {
    public enum ParentRequest: Hashable, Sendable, JSON.Coded {
        indirect case pageIdParentRequest(Notion.PageIdParentRequest)
        indirect case dataSourceIdParentRequest(Notion.DataSourceIdParentRequest)
        indirect case object(Notion.ParentRequest.Object)
        case other(JSON)
        public static var coder: Notion.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("workspace") { return .object(try Notion.ParentRequest.Object.coder.parse(json: json)) }
                    if json.isObject && Notion.has(json, ["page_id"]) { return .pageIdParentRequest(try Notion.PageIdParentRequest.coder.parse(json: json)) }
                    if json.isObject && Notion.has(json, ["database_id"]) { return .dataSourceIdParentRequest(try Notion.DataSourceIdParentRequest.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .pageIdParentRequest(let value): try Notion.PageIdParentRequest.coder.json(value)
                    case .dataSourceIdParentRequest(let value): try Notion.DataSourceIdParentRequest.coder.json(value)
                    case .object(let value): try Notion.ParentRequest.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Notion.ParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
