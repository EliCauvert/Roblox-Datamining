-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local OpenPromptModule = require(Parent.Actions.OpenPrompt)
local GetOutfitNameModule = require(Parent.Network.GetOutfitName)
local PromptTypeModule = require(Parent.PromptType)

return function(OutfitId, HumanoidDescription, RigType)
	-- upvalues: GetOutfitNameModule (copy), OpenPromptModule (copy), PromptTypeModule (copy), AvatarEditorService (copy)
	return function(p1)
		-- upvalues: GetOutfitNameModule (upval), OutfitId (copy), OpenPromptModule (upval), PromptTypeModule (upval), HumanoidDescription (copy), RigType (copy), AvatarEditorService (upval)
		GetOutfitNameModule(OutfitId):andThen(function(Result)
			-- upvalues: p1 (copy), OpenPromptModule (upval), PromptTypeModule (upval), OutfitId (upval), HumanoidDescription (upval), RigType (upval)
			p1:dispatch(OpenPromptModule(PromptTypeModule.UpdateOutfit, {
				outfitId = OutfitId,
				outfitName = Result,
				humanoidDescription = HumanoidDescription,
				rigType = RigType
			}))
		end, function(_)
			-- upvalues: AvatarEditorService (upval)
			AvatarEditorService:SignalUpdateOutfitFailed()
		end)
	end
end