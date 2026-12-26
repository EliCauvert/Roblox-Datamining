-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.Types)

return function(p1)
	return function(p2, p3)
		-- upvalues: p1 (copy)
		local v1 = p1[p2]
		assert(v1, "Invalid eventName used: " .. tostring(p2) .. " called")
		
		return v1, p3
	end
end