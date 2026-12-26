-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local ButtonVariant = require(ProfilePlatform.Parent.Foundation).Enums.ButtonVariant
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local ProfileTypes = EnumsModule.ProfileTypes

return {
	[EnumsModule.ProfileActions.PlayExperience] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy)
		return {
			variant = ButtonVariant.Emphasis,
			isLoading = p1.experienceUtilities.isLoading,
			isDisabled = not p1.experienceUtilities.isInExperience,
			text = p1.localized[EnumsModule.ProfileActions.PlayExperience],
			onActivated = {
				[ProfileTypes.User] = function()
					-- upvalues: p1 (copy)
					p1.experienceUtilities.playExperience()
				end
			}
		}
	end
}