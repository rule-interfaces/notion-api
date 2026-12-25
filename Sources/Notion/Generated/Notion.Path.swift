extension Notion {
    public struct Path: Sendable {
        let contract: Notion.API
        public var v1: Notion.Path.V1 { .init(contract: contract) }

        public init(_ api: Notion.API) { contract = api }
    }
}
