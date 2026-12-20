local DemoList = script:FindFirstAncestor("DemoList")
local Parent = DemoList.Parent

return require(Parent.PageRuntime.routePage)(require(DemoList.Generated.DemoListDefinition), {
	viewModel = require(DemoList.DemoListViewModel),
	view = {
		react = function()
			-- upvalues: DemoList (copy)
			return require(DemoList.View.React.DemoListView)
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