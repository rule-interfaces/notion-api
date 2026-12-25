public import IETF_RFC_9110

extension Notion {
    @frozen public struct Version: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Notion.Version {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Notion-Version") }

    public static var dataSources: Self { .init(rawValue: "2025-09-03") }

    public static var markdown: Self { .init(rawValue: "2026-03-11") }
}
