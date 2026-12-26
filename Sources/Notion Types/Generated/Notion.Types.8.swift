public import JSON
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulletedListItemBlockRequest: Hashable, Sendable, JSON.Coded {
        public var bulletedListItem: Notion.BulletedListItemBlockRequest.BulletedListItem?
        public var type: String?

        public init(bulletedListItem: Notion.BulletedListItemBlockRequest.BulletedListItem? = nil, type: String? = nil) {
            self.bulletedListItem = bulletedListItem
            self.type = type
        }
    }
}

extension Notion.BulletedListItemBlockRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulletedListItem: Hashable, Sendable, JSON.Coded {
        public var richText: [Notion.RichTextRequest]

        public init(richText: [Notion.RichTextRequest]) {
            self.richText = richText
        }
    }
}
