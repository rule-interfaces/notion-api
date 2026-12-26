public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Notion_Types

extension NotionContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Databases: Databases.Interface, Sendable {
        public protocol Interface {
            func get(databaseId: String) async throws(Notion.Failure) -> JSON
        }
    }
}

extension NotionContracts.API.V1.Databases: HTTP.Interface {}

extension NotionContracts.API.V1.Databases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/databases"
        \.databaseId
    }
}
