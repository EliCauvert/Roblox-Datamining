-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ResponsiveModule = require(script:FindFirstAncestor("AvatarExperienceUIKit").Parent.Responsive)

return function(Touch): boolean
	-- upvalues: ResponsiveModule (copy)
	return Touch ~= ResponsiveModule.Input.Touch
end