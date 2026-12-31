public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var groupMappings: OpenRouterContracts3.Scim.GroupMappings { get }
            var groups: OpenRouterContracts3.Scim.Groups { get }
            var organizationRoleMappings: OpenRouterContracts3.Scim.OrganizationRoleMappings { get }
            var syncJobs: OpenRouterContracts3.Scim.SyncJobs { get }
        }
    }
}

extension OpenRouterContracts3.Scim: HTTP.Interface {}
