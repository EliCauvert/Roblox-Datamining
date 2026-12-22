local Parent = script:FindFirstAncestor("MockListPage").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: UseBoundModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local Index = p1.index
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "bg-surface-100 radius-medium size-full-full align-x-center align-y-center",
		testId = "MockListCell",
		onActivated = p1.viewModel.activate,
		Size = p1.itemSize,
		LayoutOrder = Index,
		ZIndex = -Index
	}, {
		Label = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-medium content-default",
			Text = UseBoundModule(p1.viewModel.label)
		})
	})
end)

return function(ViewModel, Index, ItemSize)
	-- upvalues: TypedReactModule (copy), MemoResult (copy)
	return TypedReactModule.createElement(MemoResult, {
		viewModel = ViewModel,
		index = Index,
		itemSize = ItemSize
	}), `cell-{Index}`
end