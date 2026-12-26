-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local Players = game:GetService("Players")

return function(OutfitId, RigType)
	-- upvalues: Players (copy), AvatarEditorService (copy)
	AvatarEditorService:NoPromptSaveAvatar(Players:GetHumanoidDescriptionFromOutfitIdAsync(OutfitId), RigType, {
		BodyColors = true,
		AvatarType = true,
		Scales = true,
		Assets = true
	})
	AvatarEditorService.PromptSaveAvatarCompleted:Wait()
end