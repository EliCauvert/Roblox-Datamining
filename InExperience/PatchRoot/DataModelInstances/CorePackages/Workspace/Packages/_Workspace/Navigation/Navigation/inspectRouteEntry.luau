-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.types)
local Dev = _G.__DEV__

return function(p1)
	-- upvalues: Dev (copy)
	local Key, Value = next(p1)
	
	if Dev then
		assert(Key and Value, "route entry should contain exactly one route config")
	end
	return Key, Value
end