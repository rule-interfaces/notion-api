public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageIdParentRequest: Hashable, Sendable, JSON.Coded {
        public var pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.pageId = pageId
        }
    }
}
