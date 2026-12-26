-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)

return function(p1)
	-- upvalues: SquadUrlModule (copy)
	local Data = nil
	local CreateOrJoinSquad = p1.roduxNetworking.POST("CreateOrJoinSquad", function(Callback, p2)
		-- upvalues: p1 (copy), Data (ref), SquadUrlModule (upval)
		if p1.useMockedResponse then
			Data = {
				responseBody = {
					groupUp = {
						groupUpId = "20000000-0000-0000-0000-000000000000",
						initiatorId = 3447631062,
						createdAtTime = tostring(os.clock() * 1000),
						updatedAtTime = tostring(os.clock() * 1000),
						parentChannelId = p2.parentChannelId,
						members = {
							{ userId = 3447631062, rank = 0 },
							{ userId = 2591622000, rank = 1 },
							{ userId = 3447649029, rank = 2 },
							{ userId = 3447641701, rank = 3 },
							{ userId = 3447635964, rank = 4 },
							{ userId = 3447642362, rank = 5 }
						}
					}
				}
			}
		end
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("join-or-create-for-channel"):body({
			parentChannelId = p2.parentChannelId,
			leaveExisting = p2.leaveExisting,
			squadLocation = p2.squadLocation,
			partyAttemptId = p2.partyAttemptId,
			scheduledGroupUpId = p2.scheduledSquadId
		})
	end)
	
	if p1.useMockedResponse then
		CreateOrJoinSquad.Mock.clear()
		CreateOrJoinSquad.Mock.reply(function()
			-- upvalues: Data (ref)
			return Data
		end)
	end
	return CreateOrJoinSquad
end