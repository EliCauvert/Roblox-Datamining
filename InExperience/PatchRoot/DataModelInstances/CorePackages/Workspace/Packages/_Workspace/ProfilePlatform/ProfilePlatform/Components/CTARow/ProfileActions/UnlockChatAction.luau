-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local FoundationModule = require(Parent.Foundation)
local SocialUpsellModule = require(Parent.SocialUpsell)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local StartFacialAgeEstimationFunction = SocialUpsellModule.Thunks.startFacialAgeEstimation
local SocialUpsellType = SocialUpsellModule.Enums.SocialUpsellType
local UpsellEntrySurfaceType = SocialUpsellModule.Analytics.Enum.UpsellEntrySurfaceType
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = EnumsModule.ProfileTypes

return {
	[EnumsModule.ProfileActions.UnlockChat] = function(p1)
		-- upvalues: ButtonVariant (copy), EnumsModule (copy), ProfileTypes (copy), EventNamesModule (copy), StartFacialAgeEstimationFunction (copy), SocialUpsellType (copy), UpsellEntrySurfaceType (copy)
		return {
			variant = ButtonVariant.Emphasis,
			text = p1.localized[EnumsModule.ProfileActions.UnlockChat],
			onActivated = {
				[ProfileTypes.User] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval), StartFacialAgeEstimationFunction (upval), SocialUpsellType (upval), UpsellEntrySurfaceType (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonUnlockChat, { buttonSurface = p1.buttonSurface })
					p1.dispatch(StartFacialAgeEstimationFunction(SocialUpsellType.FacialAgeEstimation .. UpsellEntrySurfaceType.ProfileActionBar, nil, nil, UpsellEntrySurfaceType.ProfileActionBar, false))
				end
			}
		}
	end
}