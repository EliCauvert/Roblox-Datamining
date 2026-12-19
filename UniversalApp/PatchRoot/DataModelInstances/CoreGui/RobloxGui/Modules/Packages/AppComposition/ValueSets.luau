local config = {
	LuaAppsLive = require(script.LuaAppsLive),
	AppFrameworkSpecification = require(script.AppFrameworkSpecification)
}

return table.freeze({
	get = function(p1)
		-- upvalues: config (copy)
		return config[p1]
	end
})