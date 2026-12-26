-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local CloseOpenPromptModule = require(script.Parent.Parent.Actions.CloseOpenPrompt)

return function(Name)
	-- upvalues: AvatarEditorService (copy), CloseOpenPromptModule (copy)
	return function(p1)
		-- upvalues: AvatarEditorService (upval), Name (copy), CloseOpenPromptModule (upval)
		AvatarEditorService:PerformRenameOutfit(Name)
		p1:dispatch(CloseOpenPromptModule())
	end
end