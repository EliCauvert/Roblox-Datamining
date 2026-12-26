-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ConstantsModule = require(script:FindFirstAncestor("InExperienceSideSheet").Common.Constants)

return function(p1, p2)
	-- upvalues: ConstantsModule (copy)
	return p1 - ConstantsModule.MenuScreenMargin * 2 - p2
end