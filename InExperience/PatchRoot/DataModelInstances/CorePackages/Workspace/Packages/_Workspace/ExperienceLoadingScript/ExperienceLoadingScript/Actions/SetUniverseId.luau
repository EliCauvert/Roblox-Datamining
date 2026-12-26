-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("ExperienceLoadingScript").Parent
local RoduxModule = require(Parent.Rodux)
local ArgCheckModule = require(Parent.ArgCheck)

return RoduxModule.makeActionCreator(script.Name, function(p1)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(p1, "table", "SetUniverseId action expects gameIds to be a table")
	
	return { universeId = p1.universeId, placeId = p1.placeId }
end)