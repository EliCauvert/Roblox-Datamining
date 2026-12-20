local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent

return require(Parent.SduiPage.routeSduiPage)(require(Charts.Generated.ChartsDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	extensions = require(Charts.ChartsPageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	}
})