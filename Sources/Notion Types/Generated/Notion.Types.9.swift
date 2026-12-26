public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Notion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceIdParentRequest: Hashable, Sendable, JSON.Coded {
        public var databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: String?

        public init(databaseId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: String? = nil) {
            self.databaseId = databaseId
            self.type = type
        }
    }
}
