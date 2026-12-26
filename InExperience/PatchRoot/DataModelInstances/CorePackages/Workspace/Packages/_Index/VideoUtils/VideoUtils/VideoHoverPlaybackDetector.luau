-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local ReactModule = require(VideoUtils.Parent.React)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason

return function(p1)
	-- upvalues: ReactModule (copy), VideoEndReason (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), VideoEndReason (upval)
		if p1.isHovered then
			p1.requestVideoPlayback(false)
		else
			p1.cancelVideoPlayback(VideoEndReason.Unhovered)
		end
	end, {
		p1.isHovered,
		p1.requestVideoPlayback,
		p1.cancelVideoPlayback
	})
	
	return nil
end