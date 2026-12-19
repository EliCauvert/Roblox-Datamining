local Components = script:FindFirstAncestor("Components")
local PlayButtonContextualMessage = Components.PlayButtonContextualMessage

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "PlayButtonContextualMessage" }, {
	viewModel = require(PlayButtonContextualMessage.PlayButtonContextualMessageViewModel),
	extensions = {
		key = function(p1)
			return p1.universeId
		end
	},
	view = {
		react = function()
			-- upvalues: PlayButtonContextualMessage (copy)
			return require(PlayButtonContextualMessage.View.React.PlayButtonContextualMessageView)
		end
	}
})