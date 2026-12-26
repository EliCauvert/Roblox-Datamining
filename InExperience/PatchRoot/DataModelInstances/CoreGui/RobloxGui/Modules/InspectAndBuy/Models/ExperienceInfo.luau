-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MockIdModule = require(script.Parent.Parent.MockId)
local PlayabilityStatusEnum = require(game:GetService("CorePackages").Workspace.Packages.DiscoveryTypes).PlayabilityStatusEnum

return {
	mock = function()
		-- upvalues: MockIdModule (copy), PlayabilityStatusEnum (copy)
		return {
			universeId = MockIdModule(),
			name = "",
			rootPlaceId = MockIdModule(),
			isPlayable = true,
			playabilityStatus = PlayabilityStatusEnum.Playable
		}
	end,
	fromGetPlayabilityStatus = function(p1)
		return {
			universeId = tostring(p1.universeId),
			isPlayable = p1.isPlayable,
			playabilityStatus = p1.playabilityStatus
		}
	end,
	fromGetExperienceInfo = function(p1)
		return {
			universeId = tostring(p1.id),
			rootPlaceId = tostring(p1.rootPlaceId),
			name = p1.name
		}
	end
}