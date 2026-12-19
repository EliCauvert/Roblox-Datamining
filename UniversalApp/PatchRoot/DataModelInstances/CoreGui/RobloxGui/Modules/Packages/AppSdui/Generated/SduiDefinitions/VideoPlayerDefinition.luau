local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiVideoPlayback.Components.VideoPlayer).definition,
			inputs = require(Parent.SduiVideoPlayback.Mappings.SduiVideoPlayer).inputs
		})
	}
end