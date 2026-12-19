local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.GamePlayButton.Components.PlayButtonContextualMessage).definition,
			inputs = require(Parent.SduiSharedContent.Mappings.SduiPlayButtonContextualMessage).inputs
		})
	}
end