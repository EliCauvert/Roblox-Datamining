-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FFlagAlignSideSheetWindowCloseRight = require(Parent.SharedFlags).FFlagAlignSideSheetWindowCloseRight
local FFlagAvatarWorkshopAlignCloseRightModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopAlignCloseRight)
local FFlagAvatarWorkshopFixHeaderTitleCutoffModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopFixHeaderTitleCutoff)

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), FFlagAlignSideSheetWindowCloseRight (copy), FFlagAvatarWorkshopAlignCloseRightModule (copy), ReactModule (copy), FoundationModule (copy), FFlagAvatarWorkshopFixHeaderTitleCutoffModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({ headerText = p1.titleKey })
	local NoOnBack: boolean = if FFlagAlignSideSheetWindowCloseRight then p1.onBack == nil else FFlagAvatarWorkshopAlignCloseRightModule and p1.onBack == nil
	
	return (ReactModule.createElement(FoundationModule.View, {
		tag = if FFlagAvatarWorkshopFixHeaderTitleCutoffModule or FFlagAvatarWorkshopAlignCloseRightModule then {
			["row align-y-center gap-medium size-full-1200 padding-x-medium"] = true,
			["flex-x-between"] = NoOnBack
		} elseif NoOnBack then "row align-y-center gap-medium size-full-1200 padding-x-medium flex-between" else "row align-y-center gap-medium size-full-1200 padding-x-medium"
	}, {
		BackButton = if p1.onBack then ReactModule.createElement(FoundationModule.Image, {
			tag = "size-600 radius-small",
			Image = "icons/navigation/pushBack",
			testId = "avatar-workshop-back-button",
			LayoutOrder = 1,
			onActivated = p1.onBack
		}) else nil,
		CloseButton = if p1.onBack then nil elseif (FFlagAlignSideSheetWindowCloseRight or FFlagAvatarWorkshopAlignCloseRightModule) and p1.hideClose then nil else ReactModule.createElement(FoundationModule.Image, {
			tag = "size-600 radius-small",
			Image = "icons/navigation/close",
			testId = "avatar-workshop-close-button",
			onActivated = p1.onClose,
			LayoutOrder = if NoOnBack then 2 else 1
		}),
		HeaderText = ReactModule.createElement(FoundationModule.Text, {
			tag = if FFlagAvatarWorkshopAlignCloseRightModule then "fill auto-y text-title-large text-align-x-left text-truncate-end" else "auto-x text-title-large",
			Text = UseLocalizationResult.headerText,
			LayoutOrder = if NoOnBack then 1 else 2
		})
	}))
end