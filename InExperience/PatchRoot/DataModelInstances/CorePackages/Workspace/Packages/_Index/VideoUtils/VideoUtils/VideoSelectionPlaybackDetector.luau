-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local ReactModule = require(Parent.React)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local VideoPlaybackCoordinatorModule = require(VideoUtils.VideoPlaybackCoordinator)
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport

return function(p1)
	-- upvalues: ReactModule (copy), FFlagPromptsVideoSheetSupport (copy), VideoPlaybackCoordinatorModule (copy), VideoEndReason (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), FFlagPromptsVideoSheetSupport (upval), VideoPlaybackCoordinatorModule (upval), VideoEndReason (upval)
		if not p1.isSelected then
			p1.cancelVideoPlayback(VideoEndReason.Unselected)
		elseif not FFlagPromptsVideoSheetSupport or not VideoPlaybackCoordinatorModule.isExclusiveHeld() then
			p1.requestVideoPlayback(false)
		end
	end, {
		p1.isSelected,
		p1.requestVideoPlayback,
		p1.cancelVideoPlayback
	})
	
	if FFlagPromptsVideoSheetSupport then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), VideoPlaybackCoordinatorModule (upval)
			if p1.isSelected then
				local ExclusiveHoldChangedConnection = VideoPlaybackCoordinatorModule.exclusiveHoldChanged:connect(function(p2)
					-- upvalues: p1 (upval)
					if not p2 then
						p1.requestVideoPlayback(false)
					end
				end)
				
				return function()
					-- upvalues: ExclusiveHoldChangedConnection (copy)
					ExclusiveHoldChangedConnection:disconnect()
				end
			else
				return nil
			end
		end, { p1.isSelected, p1.requestVideoPlayback })
	end
	return nil
end