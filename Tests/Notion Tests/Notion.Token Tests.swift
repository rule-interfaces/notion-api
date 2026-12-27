import Notion
import Testing

@Suite struct `Notion.Token Tests` {}

extension `Notion.Token Tests` {
    @Test
    func `a token read from text is that text, and describes itself as it`() {
        let text: Swift.String = "secret"
        let token = Notion.Token(text)

        #expect(token == Notion.Token(rawValue: text))
        #expect(token.description == text)
    }
}
