-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local IconName = require(ProfilePlatform.Parent.Foundation).Enums.IconName
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Components.CTARow.Types)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = EnumsModule.ProfileTypes

return {
	[EnumsModule.ProfileActions.QrCode] = function(p1)
		-- upvalues: IconName (copy), ProfileTypes (copy), EventNamesModule (copy)
		return {
			icon = IconName.SquaresGridQr,
			onActivated = {
				[ProfileTypes.User] = function()
					-- upvalues: p1 (copy), EventNamesModule (upval)
					p1.analytics.fireAnalyticsEvent(EventNamesModule.CTAButtonShareProfileQRCode, { buttonSurface = p1.buttonSurface })
					p1.navigateTo.qRCodePage()
				end
			}
		}
	end
}