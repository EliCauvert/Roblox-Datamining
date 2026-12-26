-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)

return function(p1)
	-- upvalues: SquadUrlModule (copy)
	local LeaveSquad = p1.roduxNetworking.POST("LeaveSquad", function(Callback, p2)
		-- upvalues: SquadUrlModule (upval)
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("leave"):body({ groupUpId = p2.squadId })
	end)
	
	if p1.useMockedResponse then
		LeaveSquad.Mock.clear()
		LeaveSquad.Mock.reply(function()
			return { responseBody = {} }
		end)
	end
	return LeaveSquad
end