public import JSON
public import JSON_Macros

extension Notion {
    public enum MovePageParentRequest: Hashable, Sendable, JSON.Coded {
        indirect case object(Notion.MovePageParentRequest.Object)
        indirect case objectValue(Notion.MovePageParentRequest.ObjectValue)
        indirect case objectValueValue(Notion.MovePageParentRequest.ObjectValueValue)
        case other(JSON)
        public static var coder: Notion.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("page_id") { return .object(try Notion.MovePageParentRequest.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("database_id") { return .objectValue(try Notion.MovePageParentRequest.ObjectValue.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("workspace") { return .objectValueValue(try Notion.MovePageParentRequest.ObjectValueValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Notion.MovePageParentRequest.Object.coder.json(value)
                    case .objectValue(let value): try Notion.MovePageParentRequest.ObjectValue.coder.json(value)
                    case .objectValueValue(let value): try Notion.MovePageParentRequest.ObjectValueValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Notion.MovePageParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var pageId: String

        public init(type: String, pageId: String) {
            self.type = type
            self.pageId = pageId
        }
    }
}

extension Notion.MovePageParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var databaseId: String

        public init(type: String, databaseId: String) {
            self.type = type
            self.databaseId = databaseId
        }
    }
}

extension Notion.MovePageParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
