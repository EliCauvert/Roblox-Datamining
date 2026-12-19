local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.GamePlayButton.Components.PlayButton).definition,
			inputs = require(Parent.SduiSharedContent.Mappings.SduiPlayButton).inputs
		}),
		propInterface = { universeId = require(Parent.t).string }
	}
end