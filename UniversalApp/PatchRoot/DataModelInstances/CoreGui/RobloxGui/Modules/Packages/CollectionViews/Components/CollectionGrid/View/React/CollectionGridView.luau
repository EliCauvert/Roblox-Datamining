local Parent = script:FindFirstAncestor("CollectionViews").Parent
local _ = script:FindFirstAncestor("Components").CollectionGrid
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local Frames = {}
	
	for LayoutOrder, value in UseViewModelModuleResult(ViewModel.listRows) do
		Frames[value.key] = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = LayoutOrder,
			ZIndex = -LayoutOrder
		}, {
			Gap = if value.gapBefore == nil or value.gapBefore <= 0 then nil else TypedReactModule.createElement("UIPadding", { PaddingTop = UDim.new(0, value.gapBefore) }),
			Row = p1.renderRow(value)
		})
	end
	Frames.Layout = TypedReactModule.createElement("UIListLayout", {
		FillDirection = Enum.FillDirection.Vertical,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder
	})
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = UseViewModelModuleResult(ViewModel.containerRef),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UseViewModelModuleResult(ViewModel.Position),
		LayoutOrder = UseViewModelModuleResult(ViewModel.LayoutOrder),
		ZIndex = UseViewModelModuleResult(ViewModel.ZIndex)
	}, Frames)
end