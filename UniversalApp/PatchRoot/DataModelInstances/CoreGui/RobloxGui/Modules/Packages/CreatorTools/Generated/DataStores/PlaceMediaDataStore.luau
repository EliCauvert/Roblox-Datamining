local CreatorTools = script:FindFirstAncestor("CreatorTools")
local CreatorToolsRequestsModule = require(CreatorTools.Generated.CreatorToolsRequests)

return require(CreatorTools.Parent.Data.hostScopedEntityStore)({
	name = "CreatorTools.PlaceMedia",
	resolver = { canMultiGet = false },
	fetchData = function(p1)
		-- upvalues: CreatorToolsRequestsModule (copy)
		return (CreatorToolsRequestsModule.GetPlaceMedia({ placeId = tonumber(p1) }))
	end
})