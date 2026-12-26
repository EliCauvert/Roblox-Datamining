-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local _ = require(script.Parent.OutfitDetailsActionBar)
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen

return function(Frame)
	-- upvalues: UseNavigationFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), AvatarScreen (copy)
	local UseNavigationResult = UseNavigationFunction()
	local OutfitId = Frame.outfitId
	local UseLocalizationResult = UseLocalizationFunction({
		rename = "Feature.Avatar.Action.Rename",
		delete = "Feature.Avatar.Action.Delete"
	})
	
	return {
		renameText = UseLocalizationResult.rename,
		deleteText = UseLocalizationResult.delete,
		onRenameOutfit = ReactModule.useCallback(function()
			-- upvalues: UseNavigationResult (copy), AvatarScreen (upval), OutfitId (copy)
			UseNavigationResult.navigate(AvatarScreen.RenameOutfitDialog, { outfitId = OutfitId })
		end, { UseNavigationResult, OutfitId }),
		onDeleteOutfit = ReactModule.useCallback(function()
			-- upvalues: UseNavigationResult (copy), AvatarScreen (upval), OutfitId (copy)
			UseNavigationResult.navigate(AvatarScreen.DeleteOutfitDialog, { outfitIds = { OutfitId } })
		end, { UseNavigationResult, OutfitId }),
		LayoutOrder = Frame.LayoutOrder
	}
end