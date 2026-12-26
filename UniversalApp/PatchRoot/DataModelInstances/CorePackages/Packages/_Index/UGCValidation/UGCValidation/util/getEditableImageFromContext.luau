-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local GetEditableInstanceFromContextModule = require(Parent.util.getEditableInstanceFromContext)

return function(p1, p2, p3)
	-- upvalues: GetEditableInstanceFromContextModule (copy)
	local EditableInstanceFromContextModule, EditableInstanceFromContextModule2 = GetEditableInstanceFromContextModule(p1, p2, p3.editableImages, p3)
	
	if EditableInstanceFromContextModule then
		return true, EditableInstanceFromContextModule2
	else
		return false
	end
end