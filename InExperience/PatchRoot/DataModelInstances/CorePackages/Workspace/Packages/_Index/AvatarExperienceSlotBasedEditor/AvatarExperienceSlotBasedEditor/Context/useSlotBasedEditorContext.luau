-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent.React)
local SlotBasedEditorContextModule = require(script.Parent.SlotBasedEditorContext)

return function()
	-- upvalues: ReactModule (copy), SlotBasedEditorContextModule (copy)
	return (ReactModule.useContext(SlotBasedEditorContextModule))
end