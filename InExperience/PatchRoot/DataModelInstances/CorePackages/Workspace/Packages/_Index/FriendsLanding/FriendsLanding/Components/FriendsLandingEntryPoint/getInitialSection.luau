-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Data = {
	candidates = {
		section = require(FriendsLanding.Friends.pageSections).TrustedFriendCandidates,
		filter = require(FriendsLanding.Friends.filterStates).Trusted
	}
}

return function(Text: string, Filter)
	-- upvalues: Data (copy)
	if Text == nil then
		return nil
	else
		local Entry = Data[string.lower(Text)]
		
		return if Entry == nil or Entry.filter ~= Filter then nil else Entry.section
	end
end