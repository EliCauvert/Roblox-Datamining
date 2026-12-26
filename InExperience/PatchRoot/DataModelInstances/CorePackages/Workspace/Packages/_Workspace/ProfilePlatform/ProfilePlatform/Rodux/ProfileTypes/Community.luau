-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local RoduxModule = require(ProfilePlatform.Parent.Rodux)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Common.Types)
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)
local MergeProfileStateAndResponseModule = require(ProfilePlatform.Rodux.ProfileTypes.mergeProfileStateAndResponse)

return RoduxModule.createReducer({}, {
	[GetProfilePlatformModule.Succeeded.name] = function(p1, p2)
		-- upvalues: EnumsModule (copy), MergeProfileStateAndResponseModule (copy)
		local ResponseBody = p2.responseBody
		
		if ResponseBody.profileType == EnumsModule.ProfileTypes.Community then
			return MergeProfileStateAndResponseModule(p1, ResponseBody)
		else
			return p1
		end
	end
})