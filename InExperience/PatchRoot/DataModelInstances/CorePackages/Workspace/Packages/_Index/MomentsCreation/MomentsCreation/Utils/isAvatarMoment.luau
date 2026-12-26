-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentTypeModule = require(script:FindFirstAncestor("MomentsCreation").Enums.MomentType)

return function(p1): boolean
	-- upvalues: MomentTypeModule (copy)
	return type(p1) == "table" and p1.MomentType == MomentTypeModule.Avatar
end