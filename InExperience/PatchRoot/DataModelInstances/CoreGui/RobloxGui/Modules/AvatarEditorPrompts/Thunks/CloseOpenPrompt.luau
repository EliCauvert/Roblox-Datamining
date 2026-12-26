-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local CloseOpenPromptModule = require(Parent.Actions.CloseOpenPrompt)
local PromptTypeModule = require(Parent.PromptType)

return function(p1)
	-- upvalues: PromptTypeModule (copy), AvatarEditorService (copy), CloseOpenPromptModule (copy)
	local PromptType = p1:getState().promptInfo.promptType
	
	if PromptType == PromptTypeModule.AllowInventoryReadAccess then
		AvatarEditorService:SetAllowInventoryReadAccess(false)
	elseif PromptType == PromptTypeModule.SaveAvatar then
		AvatarEditorService:SignalSaveAvatarPermissionDenied()
	elseif PromptType == PromptTypeModule.CreateOutfit then
		AvatarEditorService:SignalCreateOutfitPermissionDenied()
	elseif PromptType == PromptTypeModule.EnterOutfitName then
		AvatarEditorService:SignalCreateOutfitPermissionDenied()
	elseif PromptType == PromptTypeModule.SetFavorite then
		AvatarEditorService:SignalSetFavoritePermissionDenied()
	elseif PromptType == PromptTypeModule.DeleteOutfit then
		AvatarEditorService:SignalDeleteOutfitPermissionDenied()
	elseif PromptType == PromptTypeModule.RenameOutfit then
		AvatarEditorService:SignalRenameOutfitPermissionDenied()
	elseif PromptType == PromptTypeModule.UpdateOutfit then
		AvatarEditorService:SignalUpdateOutfitPermissionDenied()
	elseif PromptType == PromptTypeModule.SaveAvatarTimeout then
		AvatarEditorService:SignalSaveAvatarPermissionDenied()
	elseif PromptType ~= nil then
		error("CloseOpenPrompt for unhandled prompt type " .. tostring(PromptType))
	end
	p1:dispatch(CloseOpenPromptModule())
end