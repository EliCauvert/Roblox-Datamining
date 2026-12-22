local ChalkLuaModule = require(script.Parent.Parent.ChalkLua)

return {
	default = function()
		-- upvalues: ChalkLuaModule (copy)
		return ChalkLuaModule.bold("No tests found, exiting with code 0")
	end
}