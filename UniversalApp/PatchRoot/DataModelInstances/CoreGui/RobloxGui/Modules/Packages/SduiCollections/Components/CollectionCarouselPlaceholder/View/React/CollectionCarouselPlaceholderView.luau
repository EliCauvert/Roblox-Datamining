local Parent = script:FindFirstAncestor("SduiCollections").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiPlaceholderViewModule = require(Parent.SduiPlaceholder.Components.SduiPlaceholder.View.React.SduiPlaceholderView)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local ItemPlaceholderRowModule = require(script.Parent.ItemPlaceholderRow)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

local function rowSizeOf(p1): UDim2
	return UDim2.new(1, 0, 0, if p1 then p1.itemSize.Y else 0)
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseBoundModule (copy), TypedReactModule (copy), FoundationModule (copy), SduiPlaceholderViewModule (copy), ItemPlaceholderRowModule (copy), rowSizeOf (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseBoundModuleResult = UseBoundModule(UseViewModelModuleResult(ViewModel.layout))
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.backgroundStyle)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.cornerRadius)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.itemPlaceholderNode)
	
	return TypedReactModule.createElement(FoundationModule.View, {
		AnchorPoint = UseViewModelModuleResult(ViewModel.anchorPoint),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = UseViewModelModuleResult(ViewModel.layoutOrder),
		Position = UseViewModelModuleResult(ViewModel.position),
		Size = UDim2.fromScale(1, 0),
		ZIndex = p1.zIndex or UseViewModelModuleResult(ViewModel.nodeZIndex)
	}, {
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, UseViewModelModuleResult(ViewModel.headerToRowGap))
		}),
		Header = if UseViewModelModuleResult(ViewModel.hidesHeader) then nil else TypedReactModule.createElement(SduiPlaceholderViewModule, {
			layoutOrder = 1,
			backgroundStyle = UseViewModelModuleResultResult,
			cornerRadius = UseViewModelModuleResultResult1,
			size = UDim2.new(UseViewModelModuleResult(ViewModel.headerWidthFraction), 0, 0, UseViewModelModuleResult(ViewModel.headerHeight)),
			transparencyBinding = p1.transparencyBinding
		}),
		Row = if UseViewModelModuleResultResult2 then TypedReactModule.createElement(ItemPlaceholderRowModule, {
			layoutOrder = 2,
			itemPlaceholderNode = UseViewModelModuleResultResult2,
			itemsPerRow = UseViewModelModuleResult(ViewModel.itemsPerRow),
			layout = UseBoundModuleResult,
			transparencyBinding = p1.transparencyBinding
		}) else TypedReactModule.createElement(SduiPlaceholderViewModule, {
			layoutOrder = 2,
			backgroundStyle = UseViewModelModuleResultResult,
			cornerRadius = UseViewModelModuleResultResult1,
			size = UseBoundModuleResult:map(rowSizeOf),
			transparencyBinding = p1.transparencyBinding
		})
	})
end