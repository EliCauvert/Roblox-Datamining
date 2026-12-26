-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), FoundationModule (copy), IconName (copy), IconSize (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		message = "Feature.AvatarWorkshop.Message.UsesPresetAvatars"
	})
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "row align-y-center gap-small size-full-0 auto-y padding-medium radius-medium bg-surface-200",
		testId = "avatar-workshop-preset-avatars-banner",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Icon = ReactModule.createElement(FoundationModule.Icon, {
			tag = "content-emphasis",
			LayoutOrder = 1,
			name = IconName.CircleI,
			size = IconSize.Small
		}),
		Text = ReactModule.createElement(FoundationModule.Text, {
			tag = "fill size-0-0 auto-y text-body-small text-wrap text-align-x-left content-emphasis",
			LayoutOrder = 2,
			Text = UseLocalizationResult.message
		})
	})
end