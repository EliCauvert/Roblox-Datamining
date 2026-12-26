-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local CryoModule = require(ProfilePlatform.Parent.Cryo)
local _ = require(ProfilePlatform.Common.Types)

return function(p1)
	-- upvalues: CryoModule (copy)
	if p1 then
		return CryoModule.Dictionary.map(p1, function(p2)
			return {
				id = p2.experienceId,
				universeId = tonumber(p2.experienceId),
				placeId = tonumber(p2.rootPlaceId)
			}
		end)
	else
		return {}
	end
end