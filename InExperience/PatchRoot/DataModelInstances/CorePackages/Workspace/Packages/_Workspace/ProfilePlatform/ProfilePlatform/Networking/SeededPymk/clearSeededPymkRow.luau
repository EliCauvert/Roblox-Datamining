-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local GetSduiApiStoreFunction = require(Parent.SduiSharedUtilities).getSduiApiStore
local FriendRecommendations = require(Parent.DataHydration.FriendsRecommendations).FriendRecommendations
local GetSeededPymkConfigKeyModule = require(script.Parent.getSeededPymkConfigKey)
local FFlagSduiReleaseSearchResultsPageState = require(Parent.SharedFlags).FFlagSduiReleaseSearchResultsPageState

return function(p1, p2)
	-- upvalues: GetSeededPymkConfigKeyModule (copy), FriendRecommendations (copy), FFlagSduiReleaseSearchResultsPageState (copy), GetSduiApiStoreFunction (copy)
	local SeededPymkConfigKeyModule = GetSeededPymkConfigKeyModule(p1, p2)
	FriendRecommendations.disposeStore(SeededPymkConfigKeyModule)
	
	if FFlagSduiReleaseSearchResultsPageState then
		GetSduiApiStoreFunction().releaseConfigKey(SeededPymkConfigKeyModule)
	end
end