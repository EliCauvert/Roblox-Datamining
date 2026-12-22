local MockPromotedScreen = script:FindFirstAncestor("MockPromotedScreen")
local Parent = MockPromotedScreen.Parent

return require(Parent.PageRuntime.routePage)(require(MockPromotedScreen.Generated.MockPromotedScreenDefinition), {
	viewModel = require(MockPromotedScreen.MockPromotedScreenViewModel),
	view = {
		react = function()
			-- upvalues: MockPromotedScreen (copy)
			return require(MockPromotedScreen.View.React.MockPromotedScreenView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})