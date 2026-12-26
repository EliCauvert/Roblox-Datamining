-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local RequestTypeModule = require(script.Parent.Parent.Enums.RequestType)

return function(p1): boolean
	-- upvalues: RequestTypeModule (copy)
	return p1.promptRequest.requestType ~= RequestTypeModule.None
end