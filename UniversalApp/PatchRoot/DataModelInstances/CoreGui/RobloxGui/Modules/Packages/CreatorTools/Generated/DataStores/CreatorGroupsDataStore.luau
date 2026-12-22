local CreatorTools = script:FindFirstAncestor("CreatorTools")
local CreatorToolsRequestsModule = require(CreatorTools.Generated.CreatorToolsRequests)

return require(CreatorTools.Parent.Data.hostScopedEntityStore)({
	name = "CreatorTools.CreatorGroups",
	resolver = { canMultiGet = false, shouldReplaceItems = true },
	fetchData = function(Surface)
		-- upvalues: CreatorToolsRequestsModule (copy)
		return (CreatorToolsRequestsModule.GetCreatorGroups({ surface = Surface }))
	end
})