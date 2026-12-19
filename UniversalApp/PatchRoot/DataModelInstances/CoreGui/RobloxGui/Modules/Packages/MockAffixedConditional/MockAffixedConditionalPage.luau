local MockAffixedConditional = script:FindFirstAncestor("MockAffixedConditional")
local Parent = MockAffixedConditional.Parent

return require(Parent.PageRuntime.routePage)(require(MockAffixedConditional.Generated.MockAffixedConditionalDefinition), {
	viewModel = require(MockAffixedConditional.MockAffixedConditionalViewModel),
	view = {
		react = function()
			-- upvalues: MockAffixedConditional (copy)
			return require(MockAffixedConditional.View.React.MockAffixedConditionalView)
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