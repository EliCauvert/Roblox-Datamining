-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local CollectSetModule = require(Parent.collectSet)
local ForEachModule = require(Parent.forEach)
local _ = require(Parent.Types)

return function(p1, p2)
	-- upvalues: CollectSetModule (copy), ForEachModule (copy)
	local T = {}
	local CollectSetModuleResult = CollectSetModule(p2)
	ForEachModule(p1, function(_, Key)
		-- upvalues: CollectSetModuleResult (copy), T (copy), p1 (copy)
		if not CollectSetModuleResult[Key] then
			T[Key] = p1[Key]
		end
	end)
	
	return T
end