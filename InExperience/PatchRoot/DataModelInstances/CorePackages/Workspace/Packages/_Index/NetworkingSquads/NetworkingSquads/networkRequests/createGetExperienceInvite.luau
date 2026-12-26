-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)

return function(p1)
	-- upvalues: SquadUrlModule (copy)
	return (p1.roduxNetworking.GET("GetExperienceInvite", function(Callback, p2)
		-- upvalues: SquadUrlModule (upval)
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("get-experience-invite-status"):queryArgs({
			membershipEntityId = p2.membershipEntityId,
			experienceInviteId = p2.experienceInviteId
		})
	end))
end