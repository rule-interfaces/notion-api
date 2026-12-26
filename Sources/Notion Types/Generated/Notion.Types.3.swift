public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Notion {
    public enum MovePageParentRequest: Hashable, Sendable, JSON.Coded {
        indirect case pageId(Notion.MovePageParentRequest.PageId)
        indirect case databaseId(Notion.MovePageParentRequest.DatabaseId)
        indirect case workspace(Notion.MovePageParentRequest.Workspace)
        case other(JSON)
    }
}

extension Notion.MovePageParentRequest.PageId.TypeValue {
    public var description: String { rawValue }
}

extension Notion.MovePageParentRequest.PageId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pageId = "page_id"
    }
}

extension Notion.MovePageParentRequest.DatabaseId.TypeValue {
    public var description: String { rawValue }
}

extension Notion.MovePageParentRequest.DatabaseId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case databaseId = "database_id"
    }
}

extension Notion.MovePageParentRequest.Workspace.TypeValue {
    public var description: String { rawValue }
}

extension Notion.MovePageParentRequest.Workspace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workspace
    }
}

extension Notion.MovePageParentRequest {
    public static var coder: Notion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("page_id") { return .pageId(try Notion.MovePageParentRequest.PageId.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("database_id") { return .databaseId(try Notion.MovePageParentRequest.DatabaseId.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("workspace") { return .workspace(try Notion.MovePageParentRequest.Workspace.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pageId(let value): try Notion.MovePageParentRequest.PageId.coder.json(value)
                case .databaseId(let value): try Notion.MovePageParentRequest.DatabaseId.coder.json(value)
                case .workspace(let value): try Notion.MovePageParentRequest.Workspace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Notion.MovePageParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageId: Hashable, Sendable, JSON.Coded {
        public let type: Notion.MovePageParentRequest.PageId.TypeValue
        public var pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.pageId = pageId
            self.type = .pageId
        }

        private init(type: Notion.MovePageParentRequest.PageId.TypeValue, pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.type = type
            self.pageId = pageId
        }
    }
}

extension Notion.MovePageParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseId: Hashable, Sendable, JSON.Coded {
        public let type: Notion.MovePageParentRequest.DatabaseId.TypeValue
        public var databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.databaseId = databaseId
            self.type = .databaseId
        }

        private init(type: Notion.MovePageParentRequest.DatabaseId.TypeValue, databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.type = type
            self.databaseId = databaseId
        }
    }
}

extension Notion.MovePageParentRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workspace: Hashable, Sendable, JSON.Coded {
        public let type: Notion.MovePageParentRequest.Workspace.TypeValue

        public init() {
            self.type = .workspace
        }

        private init(type: Notion.MovePageParentRequest.Workspace.TypeValue) {
            self.type = type
        }
    }
}
