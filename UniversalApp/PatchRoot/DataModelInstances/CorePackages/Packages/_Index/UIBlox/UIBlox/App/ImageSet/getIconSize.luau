-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent
local _ = require(Parent.Parent.Parent.App.Style.StyleTypes)
local IconSizeModule = require(Parent.Enum.IconSize)
local Map = {
	[IconSizeModule.Small] = 16,
	[IconSizeModule.Medium] = 36,
	[IconSizeModule.Large] = 48,
	[IconSizeModule.XLarge] = 96,
	[IconSizeModule.XXLarge] = 192
}

return function(Large, p1)
	-- upvalues: IconSizeModule (copy), Map (copy)
	assert(IconSizeModule.isEnumValue(Large))
	
	return if p1 == nil or p1.Tokens == nil then Map[Large] elseif Large == IconSizeModule.Small then p1.Tokens.Size.Size_400 elseif Large == IconSizeModule.Medium then p1.Tokens.Size.Size_900 elseif Large == IconSizeModule.Large then p1.Tokens.Size.Size_1200 elseif Large == IconSizeModule.XLarge then p1.Tokens.Size.Size_2400 elseif Large == IconSizeModule.XXLarge then 192 else nil
end