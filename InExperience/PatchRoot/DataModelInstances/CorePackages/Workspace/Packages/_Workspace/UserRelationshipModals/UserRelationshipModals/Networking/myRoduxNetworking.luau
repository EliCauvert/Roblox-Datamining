-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserRelationshipModals = script:FindFirstAncestor("UserRelationshipModals")
local Parent = UserRelationshipModals.Parent
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local HttpRequestModule = require(Parent.HttpRequest)

return (RoduxNetworkingModule.config({
	keyPath = `{require(UserRelationshipModals.Rodux.RODUX_KEY)}.NetworkStatus`,
	networkImpl = HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: HttpRequestModule (copy)
			return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
		end,
		maxRetryCount = game:DefineFastInt("AddFriendsHttpRetryCount", 3)
	})
}))