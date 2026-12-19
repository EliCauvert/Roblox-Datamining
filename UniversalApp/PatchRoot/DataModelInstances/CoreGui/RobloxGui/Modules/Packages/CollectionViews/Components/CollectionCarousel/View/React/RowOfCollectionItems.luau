local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local UseRowSizingBindingModule = require(script.Parent.useRowSizingBinding)

return (TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), UseRowSizingBindingModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local RenderItemFunction = p1.renderItem
	local RenderRecordFunction = p1.renderRecord
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.mountedItems)
	local StartingIndex: number = UseSignalStateResult.startingIndex
	local EndingIndex = UseSignalStateResult.endingIndex
	local RenderCount: number = UseSignalStateResult.renderCount
	local ItemViewModels = UseSignalStateResult.itemViewModels
	local ItemRecords = UseSignalStateResult.itemRecords
	local StartingIndexDelta = StartingIndex - 1
	local UseRowSizingBindingModuleResult, UseRowSizingBindingModuleResult2 = UseRowSizingBindingModule(p1.itemSize, p1.gutter, StartingIndexDelta)
	local ItemSize = UseRowSizingBindingModuleResult.itemSize
	
	if EndingIndex < StartingIndex then
		return TypedReactModule.createElement(TypedReactModule.Fragment, nil, nil)
	end
	local config = {
		Layout = TypedReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UseRowSizingBindingModuleResult.columnGap,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			ItemLineAlignment = if p1.uniformItemHeight then Enum.ItemLineAlignment.Stretch else nil
		})
	}
	
	if StartingIndexDelta > 0 then
		config.Padding = TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 0, Size = UseRowSizingBindingModuleResult2 })
	end
	for i = StartingIndex, EndingIndex do
		local AtResult = if i <= ItemRecords.count then ItemRecords.at(i) else nil
		local ItemViewModel = ItemViewModels[i]
		
		if AtResult == nil or not RenderRecordFunction then
			if ItemViewModel ~= nil and RenderItemFunction then
				local RenderItemResult2
				config[RenderItemResult2 .. tostring(i % RenderCount + 1)], RenderItemResult2 = RenderItemFunction(ItemViewModel, i, ItemSize)
			end
		else
			local RenderRecordResult2
			config[RenderRecordResult2 .. tostring(i % RenderCount + 1)], RenderRecordResult2 = RenderRecordFunction(AtResult, i, ItemSize)
		end
	end
	return TypedReactModule.createElement(TypedReactModule.Fragment, nil, config)
end))