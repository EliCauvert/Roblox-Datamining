-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local RoduxModule = require(ProfilePlatform.Parent.Rodux)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Common.Types)
local GetProfilePlatformModule = require(ProfilePlatform.Networking.getProfilePlatform)
local MergeProfileStateAndResponseModule = require(ProfilePlatform.Rodux.ProfileTypes.mergeProfileStateAndResponse)
local FFlagProfilePlatformGracefulVisibilityModule = require(ProfilePlatform.Flags.FFlagProfilePlatformGracefulVisibility)
local _ = require(ProfilePlatform.Types.Component)

return RoduxModule.createReducer({}, {
	[GetProfilePlatformModule.Succeeded.name] = function(p1, p2)
		-- upvalues: EnumsModule (copy), FFlagProfilePlatformGracefulVisibilityModule (copy), MergeProfileStateAndResponseModule (copy)
		local ResponseBody = p2.responseBody
		
		if ResponseBody.profileType ~= EnumsModule.ProfileTypes.User then
			return p1
		end
		local v1 = nil
		
		if FFlagProfilePlatformGracefulVisibilityModule and ResponseBody.onlyEssentialComponents ~= true then
			for _, Value in if p2.postBody and p2.postBody.components then p2.postBody.components else {} do
				if Value.component == EnumsModule.Components.Friends and ResponseBody.components[EnumsModule.Components.Friends] == nil then
					v1 = { EnumsModule.Components.Friends }
					break
				end
			end
		end
		return MergeProfileStateAndResponseModule(p1, ResponseBody, v1)
	end
})