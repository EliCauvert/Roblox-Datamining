-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local _ = require(Parent.Parent.Parent.ES7Types)
local MapModule = require(Parent.map)

return function(p1, p2): string
	-- upvalues: MapModule (copy)
	if #p1 == 0 then
		return ""
	else
		return table.concat(MapModule(p1, function(p3): string
			return (tostring(p3))
		end), p2 or ",")
	end
end