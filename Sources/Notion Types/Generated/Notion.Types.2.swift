public import JSON
public import JSON_Macros

extension Notion {
    public enum ParentRequest: Hashable, Sendable, JSON.Coded {
        indirect case pageIdParentRequest(Notion.PageIdParentRequest)
        indirect case dataSourceIdParentRequest(Notion.DataSourceIdParentRequest)
        indirect case workspace(Notion.ParentRequest.Workspace)
        case other(JSON)
    }
}

extension Notion.ParentRequest.Workspace.TypeValue {
    public var description: String { rawValue }
}

extension Notion.ParentRequest.Workspace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workspace
    }
}

extension Notion.ParentRequest {
    public static var coder: Notion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("workspace") { return .workspace(try Notion.ParentRequest.Workspace.coder.parse(json: json)) }
                if json.isObject && Notion.has(json, ["page_id"]) { return .pageIdParentRequest(try Notion.PageIdParentRequest.coder.parse(json: json)) }
                if json.isObject && Notion.has(json, ["database_id"]) { return .dataSourceIdParentRequest(try Notion.DataSourceIdParentRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pageIdParentRequest(let value): try Notion.PageIdParentRequest.coder.json(value)
                case .dataSourceIdParentRequest(let value): try Notion.DataSourceIdParentRequest.coder.json(value)
                case .workspace(let value): try Notion.ParentRequest.Workspace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Notion.ParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workspace: Hashable, Sendable, JSON.Coded {
        public let type: Notion.ParentRequest.Workspace.TypeValue

        public init() {
            self.type = .workspace
        }

        private init(type: Notion.ParentRequest.Workspace.TypeValue) {
            self.type = type
        }
    }
}
