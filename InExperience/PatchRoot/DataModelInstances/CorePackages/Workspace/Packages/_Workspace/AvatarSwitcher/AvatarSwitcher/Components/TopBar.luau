-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FFlagAlignSideSheetWindowCloseRight = require(Parent.SharedFlags).FFlagAlignSideSheetWindowCloseRight

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), FoundationModule (copy), FFlagAlignSideSheetWindowCloseRight (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		headerText = "Feature.AvatarSwitcher.Heading.SwitchAvatar"
	})
	
	return (ReactModule.createElement(FoundationModule.View, {
		tag = {
			["row flex-x-between align-y-center gap-medium size-full-1200 padding-x-medium"] = FFlagAlignSideSheetWindowCloseRight,
			["row align-y-center gap-medium size-full-1200 padding-x-medium"] = not FFlagAlignSideSheetWindowCloseRight
		}
	}, {
		CloseButton = if FFlagAlignSideSheetWindowCloseRight and p1.hideClose then nil else ReactModule.createElement(FoundationModule.Image, {
			tag = "size-600 radius-small",
			Image = "icons/navigation/close",
			onActivated = p1.onClose,
			LayoutOrder = if FFlagAlignSideSheetWindowCloseRight then 2 else nil
		}),
		HeaderText = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-x text-title-large",
			Text = UseLocalizationResult.headerText,
			LayoutOrder = if FFlagAlignSideSheetWindowCloseRight then 1 else 2
		})
	}))
end