local RoseSideSheet = script:FindFirstAncestor("RoseSideSheet")
local Parent = RoseSideSheet.Parent

return require(Parent.PageRuntime.routePage)(require(RoseSideSheet.Generated.RoseSideSheetDefinition), {
	viewModel = require(RoseSideSheet.RoseSideSheetViewModel),
	view = {
		react = function()
			-- upvalues: RoseSideSheet (copy)
			return require(RoseSideSheet.View.React.RoseSideSheetView)
		end,
		footer = function()
			-- upvalues: RoseSideSheet (copy)
			return require(RoseSideSheet.View.React.RoseSideSheetFooter)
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