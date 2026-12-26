-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local TryYieldModule = require(Parent.util.tryYield)

return function(p1, p2)
	-- upvalues: TryYieldModule (copy)
	TryYieldModule(p2)
	
	return pcall(p1)
end