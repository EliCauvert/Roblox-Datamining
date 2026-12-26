-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetPlatformTargetFunction = require(script:FindFirstAncestor("ProfileShareLinks").Parent.Analytics).getPlatformTarget

return function(p1)
	-- upvalues: GetPlatformTargetFunction (copy)
	return function(_, p2, p3, p4)
		-- upvalues: p1 (copy), GetPlatformTargetFunction (upval)
		p1:sendEventDeferred(GetPlatformTargetFunction(), if p4 then p4.context else p2, p3, p4)
	end
end