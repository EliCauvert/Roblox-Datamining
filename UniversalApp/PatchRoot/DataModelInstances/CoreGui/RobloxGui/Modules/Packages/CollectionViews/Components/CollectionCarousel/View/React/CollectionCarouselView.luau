local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local CompositionTagsModule = require(Parent.AppComposition.CompositionTags)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local CarouselScrollButtonsModule = require(Parent1.View.React.CarouselScrollButtons)
local HeaderMenuSlotModule = require(Parent1.View.React.HeaderMenuSlot)
local ReactResult = require(Parent.SectionHeader.Components.SectionHeader).react()
local ScrollingRowOfCollectionItemsModule = require(script.Parent.ScrollingRowOfCollectionItems)
local UseCarouselLayoutBindingModule = require(script.Parent.useCarouselLayoutBinding)
local UseCarouselScrollingBindingModule = require(script.Parent.useCarouselScrollingBinding)
local UseHoverOverflowBindingModule = require(script.Parent.useHoverOverflowBinding)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local UseTokensFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useTokens
local ClipAtMaxWidth = CompositionTagsModule.Utility.ClipAtMaxWidth

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseTokensFunction (copy), UseCarouselLayoutBindingModule (copy), TypedReactModule (copy), UseCarouselScrollingBindingModule (copy), UseHoverOverflowBindingModule (copy), ClipAtMaxWidth (copy), ScrollingRowOfCollectionItemsModule (copy), FoundationModule (copy), ReactResult (copy), HeaderMenuSlotModule (copy), CarouselScrollButtonsModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseTokensResult = UseTokensFunction()
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.collectionItemSize)
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.itemsPerRow)
	local UseCarouselLayoutBindingModuleResult = UseCarouselLayoutBindingModule(UseViewModelModuleResult(ViewModel.layout))
	local Gutter = UseCarouselLayoutBindingModuleResult.gutter
	local ItemSize = UseCarouselLayoutBindingModuleResult.itemSize
	local UseResult = TypedReactModule.useCallback(function(Frame)
		-- upvalues: ViewModel (copy)
		ViewModel.onContainerSizeChanged(Frame.AbsoluteSize)
	end, { ViewModel })
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.enableHoverOverflow)
	local UseHoverOverflowBindingModuleResult = UseHoverOverflowBindingModule(UseViewModelModuleResultResult2, ItemSize, UseCarouselScrollingBindingModule(UseViewModelModuleResult(ViewModel.scrollerRef), UseViewModelModuleResultResult2), Gutter)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.header)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.headerMenu)
	local ClipAtMaxWidth1 = if UseViewModelModuleResultResult then ClipAtMaxWidth else nil
	local Element = TypedReactModule.createElement(ScrollingRowOfCollectionItemsModule, {
		position = if UseHoverOverflowBindingModuleResult then UseHoverOverflowBindingModuleResult.rowPosition else nil,
		size = if UseHoverOverflowBindingModuleResult then UseHoverOverflowBindingModuleResult.rowSize else nil,
		automaticSize = UseViewModelModuleResult(ViewModel.AutomaticSize),
		onScrollingFrameChanged = ViewModel.onScrollingFrameChanged,
		onCanvasPositionChanged = ViewModel.onCanvasPositionChanged,
		columnCount = UseViewModelModuleResultResult1,
		mountedItems = UseViewModelModuleResult(ViewModel.mountedItems),
		renderItem = p1.renderItem,
		renderRecord = p1.renderRecord,
		gutter = Gutter,
		itemSize = ItemSize,
		isScrollingEnabled = UseViewModelModuleResult(ViewModel.isScrollingEnabled),
		totalItemsOnCanvas = UseViewModelModuleResult(ViewModel.totalItemsOnCanvas),
		sizingItemCount = UseViewModelModuleResult(ViewModel.sizingItemCount),
		uniformItemHeight = UseViewModelModuleResult(ViewModel.uniformItemHeight)
	})
	
	return TypedReactModule.createElement(FoundationModule.View, {
		ref = UseViewModelModuleResult(ViewModel.containerRef),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UseViewModelModuleResult(ViewModel.Position),
		LayoutOrder = UseViewModelModuleResult(ViewModel.LayoutOrder),
		testId = UseViewModelModuleResult(ViewModel.testId)
	}, {
		CollectionContent = TypedReactModule.createElement(FoundationModule.View, {
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0),
			onAbsoluteSizeChanged = UseResult
		}, {
			Layout = TypedReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, if UseViewModelModuleResultResult3 == nil and not p1.headerComponent then 0 else UseTokensResult.Size.Size_400)
			}),
			CollectionHeader = if p1.headerComponent then p1.headerComponent elseif UseViewModelModuleResultResult3 == nil then nil else TypedReactModule.createElement(ReactResult, {
				title = nil,
				subtitle = nil,
				icon = nil,
				viewModel = UseViewModelModuleResultResult3,
				right = if UseViewModelModuleResultResult4 == nil then nil else TypedReactModule.createElement(HeaderMenuSlotModule, { menu = UseViewModelModuleResultResult4 })
			}),
			Items = TypedReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 2,
				Size = if UseHoverOverflowBindingModuleResult then UseHoverOverflowBindingModuleResult.itemsSize else UDim2.new(1, 0, 0, 0),
				AutomaticSize = if UseHoverOverflowBindingModuleResult then nil else Enum.AutomaticSize.Y,
				tag = if UseHoverOverflowBindingModuleResult then nil else ClipAtMaxWidth1
			}, {
				CarouselClip = if UseHoverOverflowBindingModuleResult then TypedReactModule.createElement(FoundationModule.View, {
					Size = UseHoverOverflowBindingModuleResult.clipSize,
					Position = UseHoverOverflowBindingModuleResult.clipPosition,
					tag = ClipAtMaxWidth1
				}, { ScrollingItems = Element }) else nil,
				ScrollingItems = if UseHoverOverflowBindingModuleResult then nil else Element,
				ScrollButtons = if UseViewModelModuleResult(ViewModel.scrollButtonsEnabled) then TypedReactModule.createElement(CarouselScrollButtonsModule, {
					zIndex = 10,
					scrollLeft = ViewModel.onScrollLeft,
					scrollRight = ViewModel.onScrollRight,
					isLeftEnabled = UseViewModelModuleResult(ViewModel.isLeftEnabled),
					isRightEnabled = UseViewModelModuleResult(ViewModel.isRightEnabled),
					size = UDim2.fromScale(1, 1),
					position = UDim2.new(0.5, 0, 0, 0),
					anchorPoint = Vector2.new(0.5, 0),
					buttonOffsetFromEdge = UseTokensResult.Size.Size_200,
					onScrollButtonEnter = ViewModel.onScrollButtonEnter,
					onScrollButtonLeave = ViewModel.onScrollButtonLeave
				}) else nil
			})
		})
	})
end