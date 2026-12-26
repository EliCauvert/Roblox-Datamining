-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent
local RoactAppExperimentModule = require(Parent.RoactAppExperiment)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseUserExperimentFunction = RoactAppExperimentModule.useUserExperiment
local FStringPaginatedCarouselExperimentLayer = SharedFlagsModule.FStringPaginatedCarouselExperimentLayer

return {
	usePaginatedFriendsCarouselExperiment = function()
		-- upvalues: UseUserExperimentFunction (copy), FStringPaginatedCarouselExperimentLayer (copy)
		return true, (UseUserExperimentFunction({ FStringPaginatedCarouselExperimentLayer }, function(p1)
			-- upvalues: FStringPaginatedCarouselExperimentLayer (upval)
			return (p1[FStringPaginatedCarouselExperimentLayer] or {}).friendsSortVariant
		end))
	end
}