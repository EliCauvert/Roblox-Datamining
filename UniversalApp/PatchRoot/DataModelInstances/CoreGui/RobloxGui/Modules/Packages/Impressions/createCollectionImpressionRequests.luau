local Parent = script:FindFirstAncestor("Impressions").Parent
local CreatePulseModule = require(Parent.Pulse.createPulse)
local FollowPulseModule = require(Parent.Pulse.followPulse)

return function(_, p1)
	-- upvalues: CreatePulseModule (copy), FollowPulseModule (copy)
	local PulseModule = CreatePulseModule()
	local FollowPulseModuleResult = FollowPulseModule(p1)
	
	return {
		pulse = table.freeze({
			subscribe = function(p2)
				-- upvalues: PulseModule (copy), FollowPulseModuleResult (copy)
				local SubscribeResult = PulseModule.pulse.subscribe(p2)
				local SubscribeResult1 = FollowPulseModuleResult.subscribe(p2)
				
				return function()
					-- upvalues: SubscribeResult (copy), SubscribeResult1 (copy)
					SubscribeResult()
					SubscribeResult1()
				end
			end
		}),
		request = PulseModule.emit
	}
end