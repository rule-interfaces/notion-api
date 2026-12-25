public import JSON
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RichTextRequest: Hashable, Sendable, JSON.Coded {
        public var text: Notion.RichTextRequest.Text
        public var type: String?

        public init(text: Notion.RichTextRequest.Text, type: String? = nil) {
            self.text = text
            self.type = type
        }
    }
}

extension Notion.RichTextRequest.Text {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension Notion.RichTextRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var link: Notion.RichTextRequest.Text.Link?

        public init(content: String, link: Notion.RichTextRequest.Text.Link? = nil) {
            self.content = content
            self.link = link
        }
    }
}
