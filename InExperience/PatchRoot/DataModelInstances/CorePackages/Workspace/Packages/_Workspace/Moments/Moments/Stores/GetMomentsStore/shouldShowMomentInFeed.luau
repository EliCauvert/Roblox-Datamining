-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MomentStatus = require(script:FindFirstAncestor("Moments").Parent.MomentsTypes).Enums.MomentStatus

return function(p1): boolean
	-- upvalues: MomentStatus (copy)
	return p1.status ~= MomentStatus.Deleted and p1.isModerated ~= true
end