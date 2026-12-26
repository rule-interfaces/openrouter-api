public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKeyAssignmentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.KeyAssignment]
        public var totalCount: Int64

        public init(data: [OpenRouter.KeyAssignment], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMemberAssignmentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.MemberAssignment]
        public var totalCount: Int64

        public init(data: [OpenRouter.MemberAssignment], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
