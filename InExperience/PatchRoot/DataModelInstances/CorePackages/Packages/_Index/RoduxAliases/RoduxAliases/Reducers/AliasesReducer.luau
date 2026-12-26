-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent
local ByUserIdModule = require(Parent.Reducers.Aliases.byUserId)
local _ = require(Parent.RoduxAliasesTypes)
local T = {}

return function(p1)
	-- upvalues: T (copy), ByUserIdModule (copy)
	return function(p2, p3)
		-- upvalues: T (upval), ByUserIdModule (upval), p1 (copy)
		return { byUserId = ByUserIdModule(p1)((p2 or T).byUserId, p3) }
	end
end