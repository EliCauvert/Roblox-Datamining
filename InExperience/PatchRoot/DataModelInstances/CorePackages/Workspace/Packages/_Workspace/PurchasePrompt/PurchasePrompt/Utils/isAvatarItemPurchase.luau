-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RequestTypeModule = require(script.Parent.Parent.Enums.RequestType)
local Set = {
	[RequestTypeModule.Asset] = true,
	[RequestTypeModule.Bundle] = true,
	[RequestTypeModule.Look] = true,
	[RequestTypeModule.RobuxUpsell] = true
}

return function(p1): boolean
	-- upvalues: Set (copy)
	return Set[p1] == true
end