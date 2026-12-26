-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local FFlagLuaAppUserSeenCollectionUnifiedFields = require(script:FindFirstAncestor("SocialLuaAnalytics").Parent.SharedFlags).FFlagLuaAppUserSeenCollectionUnifiedFields

return function(List, SessionEventCount)
	-- upvalues: FFlagLuaAppUserSeenCollectionUnifiedFields (copy)
	local List1 = {}
	local List2 = {}
	local List3 = {}
	local List4 = {}
	local List5 = {}
	local List6 = {}
	local List7 = {}
	local List8 = {}
	
	for _, Value in List do
		table.insert(List1, (tostring(Value.userId)))
		table.insert(List2, (tostring(Value.index)))
		table.insert(List3, (tostring(Value.presence)))
		table.insert(List4, (tostring(Value.recommendationRank)))
		table.insert(List5, (tostring(Value.friendStatus)))
		table.insert(List6, (tostring(Value.recommendationContextType)))
		table.insert(List7, (tostring(Value.isRecommendation)))
		table.insert(List8, (tostring(Value.universeId)))
	end
	return {
		userIds = table.concat(List1, ","),
		absolutePositions = table.concat(List2, ","),
		presences = table.concat(List3, ","),
		recommendationRanks = table.concat(List4, ","),
		friendStatuses = table.concat(List5, ","),
		recommendationContextTypes = table.concat(List6, ","),
		isRecommendations = table.concat(List7, ","),
		universeIds = table.concat(List8, ","),
		tileCount = #List1,
		sessionEventCount = SessionEventCount,
		contentType = if FFlagLuaAppUserSeenCollectionUnifiedFields then "User" else nil
	}
end