-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Types)

return function(p1)
	return function(p2)
		-- upvalues: p1 (copy)
		p1:reportCounter(p2.name, p2.count or 1)
		
		return p2
	end
end