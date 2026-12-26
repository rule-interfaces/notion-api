import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Notion_Types

extension Notion.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Notion.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Notion.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Notion.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation = Notion.Failure.Explanation()
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Notion.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = Notion.Failure.Explanation()
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation.code, reason: explanation.message)
    }

    public func serialize(_ output: Notion.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Notion.Failure.Explanation.coder.serialize(Notion.Failure.Explanation(code: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Notion.Failure.Refusal: Swift.Equatable {}
extension Notion.Failure.Refusal: Swift.Hashable {}
