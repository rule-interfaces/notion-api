public import JSON
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceIdParentRequest: Hashable, Sendable, JSON.Coded {
        public var databaseId: String
        public var type: String?

        public init(databaseId: String, type: String? = nil) {
            self.databaseId = databaseId
            self.type = type
        }
    }
}
