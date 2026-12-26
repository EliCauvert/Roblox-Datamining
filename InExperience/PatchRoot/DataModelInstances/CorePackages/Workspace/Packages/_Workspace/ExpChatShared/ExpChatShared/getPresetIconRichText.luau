-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local GetPresetIconSizeModule = require(script.Parent.getPresetIconSize)

return function(p1): string
	-- upvalues: GetPresetIconSizeModule (copy)
	return `<font size='{GetPresetIconSizeModule(p0)}' weight='700' family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>lightning-bolt</font>`
end