-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local HttpService = game:GetService("HttpService")
local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)

return function(p1)
	-- upvalues: SquadUrlModule (copy), HttpService (copy)
	local Data = nil
	local SquadInvite = p1.roduxNetworking.POST("SquadInvite", function(Callback, p2)
		-- upvalues: p1 (copy), Data (ref), SquadUrlModule (upval), HttpService (upval)
		if p1.useMockedResponse then
			Data = {
				responseBody = {
					channelUpgraded = false,
					parentChannelId = p2.parentChannelId,
					results = {
						{
							userId = 3447631062,
							resultStatus = { resultType = "success", message = "message" }
						}
					}
				}
			}
		end
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("invite"):body({
			groupUpId = p2.squadId,
			invitedUserIds = p2.invitedUserIds,
			parentChannelId = p2.parentChannelId,
			isReparented = p2.isReparented,
			requestId = HttpService:GenerateGUID()
		})
	end)
	
	if p1.useMockedResponse then
		SquadInvite.Mock.clear()
		SquadInvite.Mock.reply(function()
			-- upvalues: Data (ref)
			return Data
		end)
	end
	return SquadInvite
end