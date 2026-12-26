-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script.Parent.Parent
local CloseOpenPromptModule = require(Parent.Actions.CloseOpenPrompt)
local GetConformedHumanoidDescriptionModule = require(Parent.GetConformedHumanoidDescription)

return function(p1)
	-- upvalues: GetConformedHumanoidDescriptionModule (copy), AvatarEditorService (copy), CloseOpenPromptModule (copy)
	GetConformedHumanoidDescriptionModule(p1:getState().promptInfo.humanoidDescription, false):andThen(function(Result)
		-- upvalues: AvatarEditorService (upval)
		AvatarEditorService:PerformUpdateOutfit(Result)
	end, function(_)
		-- upvalues: AvatarEditorService (upval)
		AvatarEditorService:SignalUpdateOutfitFailed()
	end)
	p1:dispatch(CloseOpenPromptModule())
end