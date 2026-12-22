local MockAffixedPersistent = script:FindFirstAncestor("MockAffixedPersistent")
local Parent = MockAffixedPersistent.Parent

return require(Parent.PageRuntime.routePage)(require(MockAffixedPersistent.Generated.MockAffixedPersistentDefinition), {
	viewModel = require(MockAffixedPersistent.MockAffixedPersistentViewModel),
	view = {
		react = function()
			-- upvalues: MockAffixedPersistent (copy)
			return require(MockAffixedPersistent.View.React.MockAffixedPersistentView)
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