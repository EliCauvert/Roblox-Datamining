local CreateTileVideoDetectorModule = require(script:FindFirstAncestor("Components").Parent.Parent.VideoAutoplay.createTileVideoDetector)

local function isNeverPlayable(): boolean
	return false
end

return function(p1, p2, Callback, Callback1)
	-- upvalues: CreateTileVideoDetectorModule (copy), isNeverPlayable (copy)
	local Video = p1.peekInputs().video
	
	if Video ~= nil then
		CreateTileVideoDetectorModule(p1, {
			videoKey = Video.videoKey,
			itemIndex = Video.itemIndex,
			playback = function(p3)
				-- upvalues: p1 (copy), Callback (copy), Callback1 (copy)
				local Video = p1.inputs(p3).video
				
				if Video and (Callback(p3) and not Callback1(p3)) then
					return Video.playback
				else
					return nil
				end
			end,
			frame = p2.guiObject,
			hasVideo = function(p3): boolean
				-- upvalues: Callback (copy), Callback1 (copy)
				return Callback(p3) and not Callback1(p3)
			end,
			isHovered = p2.isMouseOver,
			isSelected = p2.isSelected,
			isPlayable = isNeverPlayable,
			canDevicePlay = Video.canDevicePlay,
			analytics = Video.analytics,
			dwellSec = Video.dwellSec,
			isUserIntentCandidate = Video.isUserIntentCandidate
		})
		
		return
	end
end