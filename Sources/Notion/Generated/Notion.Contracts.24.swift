public import Notion_Types

extension Notion.Path.V1 {
    public struct Databases: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path.V1 {
    public var databases: Notion.Path.V1.Databases { .init(contract: contract) }
}
