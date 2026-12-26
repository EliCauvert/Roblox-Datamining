-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CallUrlModule = require(script.Parent.Parent.CALL_URL)
local _ = require(script.Parent.Parent.networkingCallTypes)

return function(p1)
	-- upvalues: CallUrlModule (copy)
	return (p1.roduxNetworking.GET({ Name = "GetSuggestedCallees" }, function(Callback)
		-- upvalues: CallUrlModule (upval)
		return Callback(CallUrlModule):path("call"):path("v1"):path("get-suggested-callees")
	end))
end