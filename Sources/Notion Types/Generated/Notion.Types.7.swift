public import JSON
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParagraphBlockRequest: Hashable, Sendable, JSON.Coded {
        public var paragraph: Notion.ParagraphBlockRequest.Paragraph?
        public var type: String?

        public init(paragraph: Notion.ParagraphBlockRequest.Paragraph? = nil, type: String? = nil) {
            self.paragraph = paragraph
            self.type = type
        }
    }
}

extension Notion.ParagraphBlockRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paragraph: Hashable, Sendable, JSON.Coded {
        public var richText: [Notion.RichTextRequest]

        public init(richText: [Notion.RichTextRequest]) {
            self.richText = richText
        }
    }
}
