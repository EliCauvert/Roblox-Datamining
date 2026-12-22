local DebugSettings = script:FindFirstAncestor("DebugSettings")
local Parent = DebugSettings.Parent

return require(Parent.PageRuntime.routePage)(require(DebugSettings.Generated.DebugSettingsDefinition), {
	viewModel = require(DebugSettings.DebugSettingsViewModel),
	view = {
		react = function()
			-- upvalues: DebugSettings (copy)
			return require(DebugSettings.View.React.DebugSettingsView)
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