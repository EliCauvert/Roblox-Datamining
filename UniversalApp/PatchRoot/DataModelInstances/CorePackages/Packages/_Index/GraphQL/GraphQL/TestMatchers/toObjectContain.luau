-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local InspectFunction = require(script.Parent.Parent.Parent.LuauPolyfill).util.inspect
local DeepContainsModule = require(script.Parent.Parent.luaUtils.deepContains)

return function(p1, p2)
	-- upvalues: DeepContainsModule (copy), InspectFunction (copy)
	local DeepContainsModuleResult = DeepContainsModule(p1, p2)
	
	return {
		pass = DeepContainsModuleResult,
		message = if DeepContainsModuleResult then "" else "received tbl: " .. InspectFunction(p2) .. " expected item to be in table: " .. InspectFunction(p1)
	}
end