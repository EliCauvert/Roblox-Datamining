-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local GetDeepValueModule = require(Parent.getDeepValue)
local _ = require(Parent.RoduxAliasesTypes)

return function(p1)
	-- upvalues: GetDeepValueModule (copy)
	local KeyPath = p1.keyPath
	
	return function(p2, p3)
		-- upvalues: GetDeepValueModule (upval), KeyPath (copy)
		return GetDeepValueModule(p2, KeyPath .. ".byUserId")[p3]
	end
end