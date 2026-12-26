-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local CloseOpenPromptModule = require(script.Parent.Parent.Actions.CloseOpenPrompt)

return function(p1)
	-- upvalues: AvatarEditorService (copy), CloseOpenPromptModule (copy)
	AvatarEditorService:SignalDeleteOutfitPermissionDenied()
	p1:dispatch(CloseOpenPromptModule())
end