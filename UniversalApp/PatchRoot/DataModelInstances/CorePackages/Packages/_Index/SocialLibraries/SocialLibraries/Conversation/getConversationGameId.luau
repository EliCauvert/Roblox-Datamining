-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local UserModel = require(script:FindFirstAncestor("SocialLibraries").dependencies).UserModel

return function(p1, p2, p3)
	-- upvalues: UserModel (copy)
	if p1.pinnedGame and p1.pinnedGame.universeId then
		return (tostring(p1.pinnedGame.universeId))
	end
	local T = {}
	
	for _, Value in pairs(p1.participants or {}) do
		local v1 = p3[Value]
		
		if v1 ~= nil and Value ~= p2 and v1.presence == UserModel.PresenceType.IN_GAME and v1.rootPlaceId then
			T[v1.rootPlaceId] = T[v1.rootPlaceId] or 0
			T[v1.rootPlaceId] += 1
		end
	end
	local BestKey = nil
	local A = 0
	
	for i, Value1 in pairs(T) do
		if A < Value1 then
			BestKey = i
			A = Value1
		end
	end
	return BestKey and tostring(BestKey) or nil
end