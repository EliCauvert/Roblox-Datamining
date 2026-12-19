local Parent = script:FindFirstAncestor("MockListPage").Parent
local GridRowKindsModule = require(Parent.CollectionViews.gridRowKinds)
local GridRowViewsModule = require(Parent.CollectionViews.gridRowViews)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local Selection = { Selectable = true }
local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: UseBoundModule (copy), TypedReactModule (copy), FoundationModule (copy), Selection (copy)
	local Slot = p1.slot
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = "bg-surface-100 radius-medium align-x-center align-y-center",
		testId = "MockListGridItem",
		onActivated = p1.viewModel.activate,
		selection = Selection,
		Size = UDim2.fromScale(1, 1),
		LayoutOrder = Slot,
		ZIndex = -Slot,
		ref = p1.focusRef
	}, {
		Label = TypedReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-medium content-default",
			Text = UseBoundModule(p1.viewModel.label)
		})
	})
end)

local function renderItem(ViewModel, _, Slot, FocusRef, _)
	-- upvalues: TypedReactModule (copy), MemoResult (copy)
	return TypedReactModule.createElement(MemoResult, { viewModel = ViewModel, slot = Slot, focusRef = FocusRef }), "item"
end

return TypedReactModule.memo(function(p1)
	-- upvalues: GridRowKindsModule (copy), GridRowViewsModule (copy), TypedReactModule (copy), renderItem (copy), FoundationModule (copy)
	local Item = p1.item
	
	return if Item.kind == GridRowKindsModule.band then TypedReactModule.createElement(GridRowViewsModule.react().band, {
		isListRow = true,
		band = Item.view.band,
		renderItem = renderItem
	}) elseif Item.kind == GridRowKindsModule.showMore then TypedReactModule.createElement(GridRowViewsModule.react().showMore, Item.view) else TypedReactModule.createElement(FoundationModule.View, {
		tag = `data-testid=MockListPageRow_{Item.key}`,
		Size = UDim2.new(1, 0, 0, Item.estimatedHeight or 0)
	})
end)