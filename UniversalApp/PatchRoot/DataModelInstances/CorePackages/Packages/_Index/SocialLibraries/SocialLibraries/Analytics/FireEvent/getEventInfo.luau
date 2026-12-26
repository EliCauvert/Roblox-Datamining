-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Types)

return function(p1)
	return function(p2)
		-- upvalues: p1 (copy)
		local v1 = p1[p2]
		assert(v1, "Invalid eventName used: " .. tostring(p2) .. " called")
		
		return v1
	end
end