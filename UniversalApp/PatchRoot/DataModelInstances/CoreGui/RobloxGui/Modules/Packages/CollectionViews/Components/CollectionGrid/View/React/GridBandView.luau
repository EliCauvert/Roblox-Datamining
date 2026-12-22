local Parent = script:FindFirstAncestor("CollectionViews").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)

return (TypedReactModule.memo(function(p1)
	-- upvalues: UseBoundModule (copy), SignalsReactModule (copy), TypedReactModule (copy)
	local Band = p1.band
	local UseBoundModuleResult = UseBoundModule(Band.cellPadding)
	local UseBoundModuleResult1 = UseBoundModule(Band.cellSize)
	local UseBoundModuleResult2 = UseBoundModule(Band.bandSize)
	local UseSignalStateResult = SignalsReactModule.useSignalState(Band.cells)
	local t = {}
	
	for i = 1, #UseSignalStateResult do
		local RenderItemResult2
		t[`slot{i}{RenderItemResult2}`], RenderItemResult2 = p1.renderItem(UseSignalStateResult[i], (Band.firstIndex - 1) * Band.columns + i, i, if i == Band.focusSlot then Band.onFocusCellMounted else nil, Band.stamp)
	end
	t.Layout = TypedReactModule.createElement("UIGridLayout", {
		FillDirectionMaxCells = Band.columns,
		CellPadding = UseBoundModuleResult,
		CellSize = UseBoundModuleResult1,
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		SortOrder = Enum.SortOrder.LayoutOrder
	})
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = if p1.isListRow then Band.onListRowFrameChanged else Band.onFrameChanged,
		Size = UseBoundModuleResult2
	}, t)
end))