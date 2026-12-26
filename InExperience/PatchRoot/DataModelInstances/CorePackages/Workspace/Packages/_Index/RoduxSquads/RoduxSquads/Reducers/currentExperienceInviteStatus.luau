-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RoduxSquads = script:FindFirstAncestor("RoduxSquads")
local RoduxModule = require(RoduxSquads.Parent.Rodux)
local CurrentExperienceInviteStatusUpdated = require(RoduxSquads.Actions).CurrentExperienceInviteStatusUpdated
local _ = require(script.Parent.Parent.RoduxSquadsTypes)

return function()
	-- upvalues: RoduxModule (copy), CurrentExperienceInviteStatusUpdated (copy)
	return RoduxModule.createReducer(false, {
		[CurrentExperienceInviteStatusUpdated.name] = function(_, p1)
			return p1.payload.isExperienceInvitePending
		end
	})
end