-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Dev = _G.__DEV__
local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1)
	-- upvalues: Dev (copy)
	if Dev then
		print("Luau now has a direct table.isfrozen call that can save the overhead of this library function call")
	end
	return table.isfrozen(p1)
end