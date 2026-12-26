-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local UseLocalizationFunction = require(SocialCommon.Parent.Localization).Hooks.useLocalization
local GetMutualFriendsTextModule = require(SocialCommon.Utils.getMutualFriendsText)

return function(MutualFriendsCount)
	-- upvalues: UseLocalizationFunction (copy), GetMutualFriendsTextModule (copy)
	return GetMutualFriendsTextModule({
		mutualFriendsCount = MutualFriendsCount,
		localized = UseLocalizationFunction({
			singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
			mutualConnections = {
				"Feature.Friends.Label.MutualFriendsTitle",
				numConnections = MutualFriendsCount
			}
		})
	})
end