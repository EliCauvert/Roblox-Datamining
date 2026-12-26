-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local IconSizeModule = require(Parent.Enum.IconSize)
local GetIconSizeModule = require(Parent.getIconSize)

return function(p1): UDim2
	-- upvalues: IconSizeModule (copy), GetIconSizeModule (copy)
	assert(IconSizeModule.isEnumValue(p1))
	local IconSizeModule1 = GetIconSizeModule(p1)
	
	return UDim2.fromOffset(IconSizeModule1, IconSizeModule1)
end