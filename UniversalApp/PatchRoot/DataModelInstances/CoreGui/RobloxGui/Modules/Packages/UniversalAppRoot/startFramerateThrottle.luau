local VideoFramerateThrottleModule = require(script:FindFirstAncestor("UniversalAppRoot").Parent.VideoAutoplay.videoFramerateThrottle)
local RunService = game:GetService("RunService")

local function _(p1)
	-- upvalues: RunService (copy), VideoFramerateThrottleModule (copy)
	RunService:setThrottleFramerateEnabled(p1)
	VideoFramerateThrottleModule.setIsAllowedByPolicy(p1)
	VideoFramerateThrottleModule.setPreferred(p1)
end

return function(p1)
	-- upvalues: RunService (copy), VideoFramerateThrottleModule (copy)
	if p1.experiments.policy("ThrottleFramerate", false) == false then
		return function() end
	else
		RunService:setThrottleFramerateEnabled(true)
		VideoFramerateThrottleModule.setIsAllowedByPolicy(true)
		VideoFramerateThrottleModule.setPreferred(true)
		
		return function()
			-- upvalues: RunService (upval), VideoFramerateThrottleModule (upval)
			RunService:setThrottleFramerateEnabled(false)
			VideoFramerateThrottleModule.setIsAllowedByPolicy(false)
			VideoFramerateThrottleModule.setPreferred(false)
		end
	end
end