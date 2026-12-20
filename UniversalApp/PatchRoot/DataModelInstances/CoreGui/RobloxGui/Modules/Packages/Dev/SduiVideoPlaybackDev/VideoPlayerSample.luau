local Parent = script:FindFirstAncestor("SduiVideoPlaybackDev").Parent.Parent
local _ = Parent.SduiVideoPlayback.Components.VideoPlayer
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		hasVideo = ConstantGetterModule(true),
		videoUri = ConstantGetterModule("rbxassetid://1"),
		isPlaying = ConstantGetterModule(true),
		isLooped = ConstantGetterModule(false),
		isSilent = ConstantGetterModule(true),
		isSkeletonShown = ConstantGetterModule(false),
		thumbnail = ConstantGetterModule(nil),
		scaleType = ConstantGetterModule(Enum.ScaleType.Crop),
		cornerRadius = ConstantGetterModule(nil),
		onVideoFrameChanged = function() end
	}
end