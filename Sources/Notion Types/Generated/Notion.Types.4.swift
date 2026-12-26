public import JSON
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortObject: Hashable, Sendable, JSON.Coded {
        public var property: String
        public var direction: Notion.SortObject.Direction

        public init(property: String, direction: Notion.SortObject.Direction) {
            self.property = property
            self.direction = direction
        }
    }
}

extension Notion.SortObject.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ascending": .ascending
            case "descending": .descending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ascending: "ascending"
        case .descending: "descending"
        case .other(let value): value
        }
    }
}

extension Notion.SortObject {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ascending
        case descending
        case other(String)
    }
}
