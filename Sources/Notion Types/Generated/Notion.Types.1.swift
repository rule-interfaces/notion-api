public import JSON

extension Notion {
    public enum BlockObjectRequest: Hashable, Sendable, JSON.Coded {
        indirect case paragraphBlockRequest(Notion.ParagraphBlockRequest)
        indirect case bulletedListItemBlockRequest(Notion.BulletedListItemBlockRequest)
        case other(JSON)
    }
}

extension Notion.BlockObjectRequest {
    public static var coder: Notion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .paragraphBlockRequest(try Notion.ParagraphBlockRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .bulletedListItemBlockRequest(try Notion.BulletedListItemBlockRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paragraphBlockRequest(let value): try Notion.ParagraphBlockRequest.coder.json(value)
                case .bulletedListItemBlockRequest(let value): try Notion.BulletedListItemBlockRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
