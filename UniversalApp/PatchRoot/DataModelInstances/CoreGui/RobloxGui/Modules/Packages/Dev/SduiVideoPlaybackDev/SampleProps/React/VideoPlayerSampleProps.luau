local Parent = script:FindFirstAncestor("SduiVideoPlaybackDev").Parent.Parent
local _ = Parent.SduiVideoPlayback.Components.VideoPlayer
local MergeSamplePropsModule = require(Parent.Dev.TypedTutilsDev.mergeSampleProps)
local config = { videoAssetId = "1", source = "Home", sourceId = "sample" }

return function(p1)
	-- upvalues: MergeSamplePropsModule (copy), config (copy)
	return MergeSamplePropsModule(config, p1)
end