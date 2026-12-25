public import JSON
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageIdParentRequest: Hashable, Sendable, JSON.Coded {
        public var pageId: String

        public init(pageId: String) {
            self.pageId = pageId
        }
    }
}
