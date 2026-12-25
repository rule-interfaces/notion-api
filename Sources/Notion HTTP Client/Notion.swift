#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Notion

    extension Notion {
        public static func client(token: Notion.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let markdown = IETF.RFC.`9110`.Field(name: Notion.Version.field, value: try .init(Notion.Version.markdown.rawValue))
            return
                client
                .origin(IETF.RFC.`3986`.URI(unchecked: "https://api.notion.com"))
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init("Bearer \(token.description)")))
                .header(IETF.RFC.`9110`.Field(name: Notion.Version.field, value: try .init(Notion.Version.dataSources.rawValue)))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
                .prepared { request throws(HTTP.Client.Error) in
                    guard Self.isMarkdown(request.target.reference), request.headers[markdown.name].isEmpty else { return request }
                    var request = request
                    request.headers.append(markdown)
                    return request
                }
        }

        private static func isMarkdown(_ reference: String?) -> Bool {
            guard let path = reference?.prefix(while: { $0 != "?" }) else { return false }
            return path.hasPrefix("/v1/pages/") && path.hasSuffix("/markdown")
        }
    }
#endif
