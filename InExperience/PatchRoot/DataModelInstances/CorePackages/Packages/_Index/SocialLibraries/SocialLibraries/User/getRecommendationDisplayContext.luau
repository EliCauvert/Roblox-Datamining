-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local RecommendationContextType = require(script:FindFirstAncestor("SocialLibraries").dependencies).RoduxFriends.Enums.RecommendationContextType

local function v1(p1) --[[ Line: 49 | Recovered 1 call inlined by the compiler ]]
	return if p1.mutualFriendsCount then p1.mutualFriendsCount else p1.mutualFriendsList and #p1.mutualFriendsList or 0
end

return function(p1)
	-- upvalues: RecommendationContextType (copy), v1 (copy)
	local Icon = nil
	local FeatureFriendsLabelSingularMutualFriend: string? = nil
	local Formatter: ((string) -> any)? = nil
	local RawValueResult = p1.contextType and p1.contextType.rawValue() or nil
	local v1 = v1(p1)
	
	if RawValueResult == RecommendationContextType.MutualFriends.rawValue() and v1 > 0 then
		Formatter = function(Text: string)
			-- upvalues: v1 (copy)
			return if Text then tostring(v1) .. " " .. string.lower(Text) else nil
		end
		
		FeatureFriendsLabelSingularMutualFriend = if v1 == 1 then "Feature.Friends.Label.SingularMutualFriend" else "Feature.Friends.Label.MutualFriends"
		Icon = { path = "icons/status/player/friend" }
	elseif RawValueResult == RecommendationContextType.Frequents.rawValue() then
		FeatureFriendsLabelSingularMutualFriend = "Feature.Friends.Label.Frequent"
	end
	return {
		icon = Icon,
		label = {
			text = nil,
			formatter = Formatter,
			textKey = FeatureFriendsLabelSingularMutualFriend
		}
	}
end