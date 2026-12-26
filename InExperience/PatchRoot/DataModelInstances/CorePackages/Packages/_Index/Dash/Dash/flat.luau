-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local AppendModule = require(Parent.append)
local ForEachModule = require(Parent.forEach)

return function(p1)
	-- upvalues: ForEachModule (copy), AppendModule (copy)
	local T = {}
	ForEachModule(p1, function(p2)
		-- upvalues: AppendModule (upval), T (copy)
		AppendModule(T, p2)
	end)
	
	return T
end