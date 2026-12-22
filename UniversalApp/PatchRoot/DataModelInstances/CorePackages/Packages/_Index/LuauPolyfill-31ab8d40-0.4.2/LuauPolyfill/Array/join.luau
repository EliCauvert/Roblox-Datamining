local _ = require(script.Parent.Parent.types)
local MapModule = require(script.Parent.map)

return function(p1, p2): string
	-- upvalues: MapModule (copy)
	return if #p1 == 0 then "" else table.concat(MapModule(p1, function(p3): string
		return (tostring(p3))
	end), p2 or ",")
end