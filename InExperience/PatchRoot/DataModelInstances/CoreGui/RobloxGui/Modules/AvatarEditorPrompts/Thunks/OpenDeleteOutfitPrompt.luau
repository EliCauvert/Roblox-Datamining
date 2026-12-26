-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local _ = game:GetService("CorePackages")
local _ = game:GetService("HttpRbxApiService")
local Parent = script.Parent.Parent
local OpenPromptModule = require(Parent.Actions.OpenPrompt)
local GetOutfitNameModule = require(Parent.Network.GetOutfitName)
local PromptTypeModule = require(Parent.PromptType)

return function(OutfitId)
	-- upvalues: GetOutfitNameModule (copy), OpenPromptModule (copy), PromptTypeModule (copy), AvatarEditorService (copy)
	return function(p1)
		-- upvalues: GetOutfitNameModule (upval), OutfitId (copy), OpenPromptModule (upval), PromptTypeModule (upval), AvatarEditorService (upval)
		GetOutfitNameModule(OutfitId):andThen(function(Result)
			-- upvalues: p1 (copy), OpenPromptModule (upval), PromptTypeModule (upval), OutfitId (upval)
			p1:dispatch(OpenPromptModule(PromptTypeModule.DeleteOutfit, { outfitId = OutfitId, outfitName = Result }))
		end, function(_)
			-- upvalues: AvatarEditorService (upval)
			AvatarEditorService:SignalDeleteOutfitFailed()
		end)
	end
end