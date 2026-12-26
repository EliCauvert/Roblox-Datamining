-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ResponsiveModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.Responsive)

return function(): boolean
	-- upvalues: ResponsiveModule (copy)
	local UseLastInputResult = ResponsiveModule.useLastInput()
	
	return ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Directional or UseLastInputResult == ResponsiveModule.Input.Directional
end