-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UseUserExperimentFunction = require(script:FindFirstAncestor("FriendsMenu").Parent.RoactAppExperiment).useUserExperiment
local SortInvitesByScoreExperimentLayer = game:DefineFastString("SortInvitesByScoreExperimentLayer", "Social.Friends")

return {
	FFlagEnableSortInvitesByScoreExperiment = game:DefineFastFlag("EnableSortInvitesByScoreExperiment", false),
	FFlagSortInvitesByScoreEnabledForAll = game:DefineFastFlag("SortInvitesByScoreEnabledForAll", false),
	useSortInvitesByScoreExperiment = function()
		-- upvalues: UseUserExperimentFunction (copy), SortInvitesByScoreExperimentLayer (copy)
		return (UseUserExperimentFunction({ SortInvitesByScoreExperimentLayer }, function(p1)
			-- upvalues: SortInvitesByScoreExperimentLayer (upval)
			return (p1[SortInvitesByScoreExperimentLayer] or {}).sortInvitesByScore
		end))
	end
}