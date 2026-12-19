local _ = script:FindFirstAncestor("CollectionLayout").Parent
local config = {
	LuaAppsLive = require(script.CompositionItemsPerRow),
	AppFrameworkSpecification = require(script.CompositionItemsPerRow)
}

return table.freeze({
	get = function(p1)
		-- upvalues: config (copy)
		return config[p1]
	end
})