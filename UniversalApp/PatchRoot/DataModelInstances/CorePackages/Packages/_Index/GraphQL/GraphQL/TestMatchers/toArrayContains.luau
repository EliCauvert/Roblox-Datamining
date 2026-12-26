-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local InspectFunction = require(Parent.Parent.LuauPolyfill).util.inspect
local ArrayContainsModule = require(Parent.luaUtils.arrayContains)

return function(p1, p2, p3)
	-- upvalues: ArrayContainsModule (copy), InspectFunction (copy)
	local ArrayContainsModuleResult = ArrayContainsModule(p1, p2, p3)
	
	return {
		pass = ArrayContainsModuleResult,
		message = if ArrayContainsModuleResult then "" else "received tbl: " .. InspectFunction(p2) .. " expected item to be in table: " .. InspectFunction(p1)
	}
end