local _ = script:FindFirstAncestor("Components").Parent.Parent
local CreateTileStateModule = require(script.Parent.createTileState)

return function(p1)
	-- upvalues: CreateTileStateModule (copy)
	return { tile = CreateTileStateModule(p1) }
end