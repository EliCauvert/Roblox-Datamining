-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CallUrlModule = require(script.Parent.Parent.CALL_URL)
local _ = require(script.Parent.Parent.networkingCallTypes)

return function(p1)
	-- upvalues: CallUrlModule (copy)
	return (p1.roduxNetworking.GET({ Name = "GetCallHistory" }, function(Callback, p2)
		-- upvalues: CallUrlModule (upval)
		return Callback(CallUrlModule):path("call"):path("v1"):path("get-call-history"):queryArgs({
			universeId = if p2 then p2.universeId else nil,
			limit = if p2 then p2.limit else nil,
			cursor = if p2 then p2.cursor else nil
		})
	end))
end