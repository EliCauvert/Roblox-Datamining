-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local AddAvatarDialogModule = require(AvatarWorkshop.Components.AddAvatarDialog.AddAvatarDialog)
local DuplicateAvatarDialogModule = require(AvatarWorkshop.Components.DuplicateAvatarDialog.DuplicateAvatarDialog)
local NameAvatarDialogModule = require(AvatarWorkshop.Components.NameAvatarDialog.NameAvatarDialog)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local SaveAvatarFlowStepEnumModule = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)

return function(p1)
	-- upvalues: SaveAvatarFlowStepEnumModule (copy), ReactModule (copy), DuplicateAvatarDialogModule (copy), AddAvatarDialogModule (copy), NameAvatarDialogModule (copy)
	if p1.step == SaveAvatarFlowStepEnumModule.DuplicateNotice then
		return ReactModule.createElement(DuplicateAvatarDialogModule, {
			outfitName = p1.duplicateOutfitName,
			onConfirm = p1.onConfirmDuplicate,
			onCancel = p1.onCancel
		})
	elseif p1.step == SaveAvatarFlowStepEnumModule.AddAvatar then
		return ReactModule.createElement(AddAvatarDialogModule, { onConfirm = p1.onConfirmAvatar, onCancel = p1.onCancel })
	elseif p1.step == SaveAvatarFlowStepEnumModule.NameAvatar then
		return ReactModule.createElement(NameAvatarDialogModule, {
			defaultName = p1.defaultName,
			onConfirm = p1.onConfirmName,
			onCancel = p1.onCancel
		})
	else
		return nil
	end
end