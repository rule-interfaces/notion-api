public import Notion_Types

extension Notion.Path {
    public struct V1: Sendable {
        package let contract: NotionContracts.API
    }
}

extension Notion.Path {
    public var v1: Notion.Path.V1 { .init(contract: contract) }
}
