-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local CryoModule = require(ProfilePlatform.Parent.Cryo)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)

function refreshProfilePlatform(p1)
	-- upvalues: CryoModule (copy), EnumsModule (copy), GetProfilePlatformModule (copy)
	return GetProfilePlatformModule.API({
		includeComponentOrdering = false,
		profileType = p1.profileType,
		profileId = p1.profileId,
		components = CryoModule.List.map(p1.components, function(Component)
			-- upvalues: EnumsModule (upval)
			local Data = { component = Component }
			
			if Component == EnumsModule.Components.Actions then
				Data.isActionsV2Supported = true
			end
			return Data
		end)
	})
end

return refreshProfilePlatform