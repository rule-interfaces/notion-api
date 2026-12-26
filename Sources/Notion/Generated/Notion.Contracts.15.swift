public import Notion_Types

extension Notion {
    public struct Path: Sendable {
        package let contract: NotionContracts.API

        public init(_ api: NotionContracts.API) { contract = api }
    }
}
