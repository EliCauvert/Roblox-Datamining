local PrivatePlaytesters = script:FindFirstAncestor("PrivatePlaytesters")
local PrivatePlaytestersRequestsModule = require(PrivatePlaytesters.Generated.PrivatePlaytestersRequests)

return require(PrivatePlaytesters.Parent.Data.hostScopedEntityStore)({
	name = "PrivatePlaytesters.IsPrivatePlaytester",
	resolver = { canMultiGet = false },
	fetchData = function(p1)
		-- upvalues: PrivatePlaytestersRequestsModule (copy)
		return (PrivatePlaytestersRequestsModule.GetIsPrivatePlaytester({ universeId = tonumber(p1) }))
	end
})