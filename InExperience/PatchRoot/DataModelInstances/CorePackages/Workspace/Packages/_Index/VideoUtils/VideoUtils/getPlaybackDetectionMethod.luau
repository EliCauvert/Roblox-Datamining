-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local ResponsiveModule = require(VideoUtils.Parent.Responsive)
local VideoPlaybackDetectionMethodModule = require(VideoUtils.VideoPlaybackDetectionMethod)

return function(Directional, p1)
	-- upvalues: VideoPlaybackDetectionMethodModule (copy), ResponsiveModule (copy)
	return if p1 then VideoPlaybackDetectionMethodModule.Hover elseif Directional == ResponsiveModule.Input.Touch then VideoPlaybackDetectionMethodModule.Viewport elseif Directional == ResponsiveModule.Input.Directional then VideoPlaybackDetectionMethodModule.Selection else nil
end