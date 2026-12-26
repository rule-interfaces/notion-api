public import JSON
public import Notion_Types

extension Notion.Path.V1 {
    public struct Database: Sendable {
        package let contract: NotionContracts.API
        package let databaseId: String
    }
}

extension Notion.Path.V1 {
    public func database(_ databaseId: String) -> Notion.Path.V1.Database { .init(contract: contract, databaseId: databaseId) }
}

extension Notion.Path.V1.Database {
    public func get() async throws(Notion.Failure) -> JSON { try await self.contract.v1.databases.get(databaseId: self.databaseId) }
}
