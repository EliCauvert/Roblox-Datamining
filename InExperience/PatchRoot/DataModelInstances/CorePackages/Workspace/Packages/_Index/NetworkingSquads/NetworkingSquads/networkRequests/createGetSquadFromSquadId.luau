-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)

return function(p1)
	-- upvalues: SquadUrlModule (copy)
	local Data = nil
	local GetSquadFromSquadId = p1.roduxNetworking.GET("GetSquadFromSquadId", function(Callback, p2)
		-- upvalues: p1 (copy), Data (ref), SquadUrlModule (upval)
		if p1.useMockedResponse then
			Data = { responseBody = { groupUp = p2.mockedSquad } }
		end
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("status"):queryArgs({ groupUpId = p2.squadId })
	end)
	
	if p1.useMockedResponse then
		GetSquadFromSquadId.Mock.clear()
		GetSquadFromSquadId.Mock.reply(function()
			-- upvalues: Data (ref)
			return Data
		end)
	end
	return GetSquadFromSquadId
end