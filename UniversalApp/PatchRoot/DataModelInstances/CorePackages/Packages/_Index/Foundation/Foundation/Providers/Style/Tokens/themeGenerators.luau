-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ColorModeModule = require(Foundation.Enums.ColorMode)
local RbxDesignFoundationsModule = require(Parent.RbxDesignFoundations)
local ThemeNameModule = require(Foundation.Enums.ThemeName)

return {
	getGenerator = function(p1, Light)
		-- upvalues: RbxDesignFoundationsModule (copy), ThemeNameModule (copy), ColorModeModule (copy)
		local Themes = RbxDesignFoundationsModule.themes
		local v1 = (Themes[p1] or Themes[ThemeNameModule.Default])()
		
		return if Light == ColorModeModule.Light then v1.Light else v1.Dark
	end
}