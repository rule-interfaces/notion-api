public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Notion_Types

extension NotionContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blocks: Blocks.Interface, Sendable {
        public protocol Interface {
            var children: NotionContracts.API.V1.Blocks.Children { get }
            func get(blockId: String) async throws(Notion.Failure) -> JSON
            func update(blockId: String, _ request: NotionContracts.API.V1.Blocks.Request.Update) async throws(Notion.Failure) -> JSON
            func delete(blockId: String) async throws(Notion.Failure) -> JSON
        }
    }
}

extension NotionContracts.API.V1.Blocks: HTTP.Interface {}

extension NotionContracts.API.V1.Blocks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/blocks"
        \.blockId
    }
}

extension NotionContracts.API.V1.Blocks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/blocks"
        \.blockId
        HTTP.Body.json(NotionContracts.API.V1.Blocks.Request.Update.self)
    }
}

extension NotionContracts.API.V1.Blocks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/blocks"
        \.blockId
    }
}

extension NotionContracts.API.V1.Blocks {
    public enum Request {}
}

extension NotionContracts.API.V1.Blocks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: JSON?
        public var archived: Bool?

        public init(type: JSON? = nil, archived: Bool? = nil) {
            self.type = type
            self.archived = archived
        }
    }
}
