local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local MemoByIdentityModule = require(Parent.DesignTokens.memoByIdentity)
local CarouselScrollButtonsModule = require(Parent1.View.React.CarouselScrollButtons)
local HeaderMenuSlotModule = require(Parent1.View.React.HeaderMenuSlot)
local ReactResult = require(Parent.SectionHeader.Components.SectionHeader).react()
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local Selection = { Selectable = false }
local Callback = MemoByIdentityModule(function(p1)
	-- upvalues: FoundationModule (copy)
	return {
		AutomaticCanvasSize = Enum.AutomaticSize.X,
		CanvasSize = p1.size,
		ScrollingDirection = Enum.ScrollingDirection.X,
		scrollBarVisibility = FoundationModule.Enums.Visibility.None
	}
end)

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), TypedReactModule (copy), FoundationModule (copy), ReactResult (copy), HeaderMenuSlotModule (copy), Selection (copy), Callback (copy), CarouselScrollButtonsModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = UseTokensFunction()
	local t = {}
	local RenderItemFunction = p1.renderItem
	local RenderRecordFunction = p1.renderRecord
	
	if RenderItemFunction then
		for i, value in UseViewModelModuleResult(ViewModel.itemViewModels) do
			local RenderItemResult2
			t[RenderItemResult2 .. tostring(i)], RenderItemResult2 = RenderItemFunction(value, i)
		end
	end
	if RenderRecordFunction then
		local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.itemRecords)
		
		for i1 = 1, UseViewModelModuleResultResult.count do
			local RenderRecordResult2
			t[RenderRecordResult2 .. tostring(i1)], RenderRecordResult2 = RenderRecordFunction(UseViewModelModuleResultResult.at(i1), i1)
		end
	end
	local YOffset = UseViewModelModuleResult(ViewModel.itemHeight)
	local Offset: number = UseViewModelModuleResult(ViewModel.sideMargin)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.header)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.headerMenu)
	local HasUseViewModelModuleResultResult = UseViewModelModuleResultResult1 ~= nil
	
	return TypedReactModule.createElement(FoundationModule.View, {
		ref = UseViewModelModuleResult(ViewModel.containerRef),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UseViewModelModuleResult(ViewModel.Position),
		LayoutOrder = UseViewModelModuleResult(ViewModel.LayoutOrder),
		testId = UseViewModelModuleResult(ViewModel.testId)
	}, {
		Padding = TypedReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, Offset),
			PaddingRight = UDim.new(0, Offset)
		}),
		Layout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, if HasUseViewModelModuleResultResult or p1.headerComponent ~= nil then UseViewModelModuleResult(ViewModel.headerContentPadding) or UseTokensResult.Size.Size_400 else 0)
		}),
		Header = if p1.headerComponent then p1.headerComponent elseif UseViewModelModuleResultResult1 == nil then nil else TypedReactModule.createElement(ReactResult, {
			title = nil,
			subtitle = nil,
			icon = nil,
			viewModel = UseViewModelModuleResultResult1,
			right = if UseViewModelModuleResultResult2 == nil then nil else TypedReactModule.createElement(HeaderMenuSlotModule, { menu = UseViewModelModuleResultResult2 })
		}),
		ContentFrame = TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 2, Size = UDim2.new(1, 0, 0, YOffset) }, {
			DynamicScrollingFrame = TypedReactModule.createElement(FoundationModule.ScrollView, {
				ZIndex = 1,
				ClipsDescendants = false,
				Size = UDim2.new(1, 0, 0, YOffset),
				selection = Selection,
				layout = UseViewModelModuleResult(ViewModel.itemLayout),
				scroll = Callback(UseViewModelModuleResult(ViewModel.canvas)),
				scrollingFrameRef = ViewModel.onScrollingFrameChanged,
				onAbsoluteWindowSizeChanged = ViewModel.onAbsoluteWindowSizeChanged,
				onCanvasPositionChanged = ViewModel.onCanvasPositionChanged
			}, t),
			ScrollButtons = if UseViewModelModuleResult(ViewModel.scrollButtonsEnabled) then TypedReactModule.createElement(CarouselScrollButtonsModule, {
				zIndex = 2,
				anchorPoint = Vector2.new(0.5, 0),
				position = UDim2.new(0.5, 0, 0, 0),
				size = UDim2.new(1, 2 * Offset, 0, YOffset),
				buttonOffsetFromEdge = UseTokensResult.Size.Size_200,
				scrollLeft = ViewModel.onScrollLeft,
				scrollRight = ViewModel.onScrollRight,
				isLeftEnabled = UseViewModelModuleResult(ViewModel.isLeftEnabled),
				isRightEnabled = UseViewModelModuleResult(ViewModel.isRightEnabled)
			}) else nil
		})
	})
end