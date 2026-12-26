-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local AvatarScreenModule = require(AvatarExperienceNavigation.Enums.AvatarScreen)
local ClearScreensModule = require(AvatarExperienceNavigation.NavigationActions.ClearScreens)
local _ = require(AvatarExperienceNavigation.Types.NavigationType)

return function(p1)
	-- upvalues: ClearScreensModule (copy), AvatarScreenModule (copy)
	p1.dispatch(ClearScreensModule({
		AvatarScreenModule.SendGiftRecipientPicker,
		AvatarScreenModule.SendGiftReview
	}))
end