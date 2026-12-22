local Parent = script:FindFirstAncestor("TileDev").Parent.Parent
local _ = Parent.Tile.Components.BoundTile
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local TileStateModule = require(script.Parent.tileState)

return function()
	-- upvalues: ConstantGetterModule (copy), TileStateModule (copy)
	return { tile = ConstantGetterModule(TileStateModule()) }
end