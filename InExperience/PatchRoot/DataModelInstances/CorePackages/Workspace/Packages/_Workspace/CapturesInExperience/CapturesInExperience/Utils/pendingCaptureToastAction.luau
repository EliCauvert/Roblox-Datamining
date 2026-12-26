-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Types)
local v1 = nil

return {
	set = function(p1)
		-- upvalues: v1 (ref)
		v1 = p1
	end,
	consume = function()
		-- upvalues: v1 (ref)
		local v2 = v1
		v1 = nil
		
		return v2
	end
}