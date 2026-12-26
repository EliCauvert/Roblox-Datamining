-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppPage = require(script:FindFirstAncestor("FriendsLanding").Parent.RobloxAppEnums).AppPage

return function(p1): boolean
	-- upvalues: AppPage (copy)
	local DangerouslyGetParentResult = p1._dangerouslyGetParent()
	
	if DangerouslyGetParentResult then
		local DangerouslyGetParentResult1 = DangerouslyGetParentResult._dangerouslyGetParent()
		
		if DangerouslyGetParentResult1 then
			return DangerouslyGetParentResult1.state.routeName == AppPage.CoHubMyConnections
		end
	end
	return false
end