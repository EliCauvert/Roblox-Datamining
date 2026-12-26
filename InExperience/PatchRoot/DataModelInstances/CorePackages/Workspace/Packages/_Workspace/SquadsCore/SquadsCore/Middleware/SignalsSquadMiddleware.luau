-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local NetworkingSquadsModule = require(SquadsCore.Http.NetworkingSquads)
local GetSquadExperienceInviteStoreModule = require(SquadsCore.Stores.GetSquadExperienceInviteStore)
local Methods = {
	[NetworkingSquadsModule.GetExperienceInvite.Succeeded.name] = function(p1)
		-- upvalues: GetSquadExperienceInviteStoreModule (copy)
		GetSquadExperienceInviteStoreModule(false).getExperienceInviteSucceeded(p1.responseBody)
	end,
	[NetworkingSquadsModule.VoteForExperienceInvite.Succeeded.name] = function(p1)
		-- upvalues: GetSquadExperienceInviteStoreModule (copy)
		GetSquadExperienceInviteStoreModule(false).voteForExperienceInviteSucceeded(p1.responseBody)
	end
}

return function(Callback, _)
	-- upvalues: Methods (copy)
	return function(p1)
		-- upvalues: Callback (copy), Methods (upval)
		local CallbackResult = Callback(p1)
		local Method: (any) -> () = Methods[p1.type]
		
		if Method then
			Method(p1)
		end
		return CallbackResult
	end
end