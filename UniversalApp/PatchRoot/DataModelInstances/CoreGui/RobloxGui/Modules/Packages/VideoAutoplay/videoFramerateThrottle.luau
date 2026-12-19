local RunService = game:GetService("RunService")
local VideoPlaybackFramerateThrottle = require(script:FindFirstAncestor("VideoAutoplay").Parent.Host.HostScope).declare("VideoPlayback.framerateThrottle", function()
	return {
		isAllowedByPolicy = false,
		preferred = false,
		playingCoordinatorCount = 0
	}
end)

local function _(p1)
	-- upvalues: VideoPlaybackFramerateThrottle (copy), RunService (copy)
	if VideoPlaybackFramerateThrottle.get().isAllowedByPolicy then
		RunService:setThrottleFramerateEnabled(p1)
	end
end

return table.freeze({
	setIsAllowedByPolicy = function(IsAllowedByPolicy)
		-- upvalues: VideoPlaybackFramerateThrottle (copy)
		VideoPlaybackFramerateThrottle.get().isAllowedByPolicy = IsAllowedByPolicy
	end,
	setPreferred = function(Preferred)
		-- upvalues: VideoPlaybackFramerateThrottle (copy)
		VideoPlaybackFramerateThrottle.get().preferred = Preferred
	end,
	onPlaybackStarted = function(p1)
		-- upvalues: VideoPlaybackFramerateThrottle (copy), RunService (copy)
		if VideoPlaybackFramerateThrottle.get().isAllowedByPolicy then
			RunService:setThrottleFramerateEnabled(false)
		end
		if not p1 then
			local GetResult = VideoPlaybackFramerateThrottle.get()
			GetResult.playingCoordinatorCount += 1
		end
	end,
	onPlaybackEnded = function()
		-- upvalues: VideoPlaybackFramerateThrottle (copy)
		local GetResult = VideoPlaybackFramerateThrottle.get()
		GetResult.playingCoordinatorCount -= 1
	end,
	restoreIfIdle = function()
		-- upvalues: VideoPlaybackFramerateThrottle (copy), RunService (copy)
		local GetResult = VideoPlaybackFramerateThrottle.get()
		
		if GetResult.playingCoordinatorCount == 0 then
			local Preferred = GetResult.preferred
			
			if VideoPlaybackFramerateThrottle.get().isAllowedByPolicy then
				RunService:setThrottleFramerateEnabled(Preferred)
			end
		end
	end
})