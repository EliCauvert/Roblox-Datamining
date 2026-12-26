-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent
local ReactModule = require(Parent.Parent.React)
local ThemeBackgroundSliceModule = require(Parent.ThemeBackgroundSlice)
local UseThemeBackgroundModule = require(Parent.useThemeBackground)

return function()
	-- upvalues: UseThemeBackgroundModule (copy), ReactModule (copy), ThemeBackgroundSliceModule (copy)
	local UseThemeBackgroundModuleResult = UseThemeBackgroundModule()
	
	if UseThemeBackgroundModuleResult then
		return ReactModule.createElement(ThemeBackgroundSliceModule, {
			image = UseThemeBackgroundModuleResult.image,
			baseColor = UseThemeBackgroundModuleResult.baseColor
		})
	else
		return nil
	end
end