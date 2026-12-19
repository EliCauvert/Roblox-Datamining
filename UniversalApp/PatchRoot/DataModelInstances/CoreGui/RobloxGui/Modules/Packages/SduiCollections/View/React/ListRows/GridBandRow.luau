local Parent = script:FindFirstAncestor("SduiCollections").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiCollectionItemFrameViewModule = require(Parent.SduiCollectionItemFrame.Components.SduiCollectionItemFrame.View.React.SduiCollectionItemFrameView)
local GridBandViewModule = require(Parent.CollectionViews.Components.CollectionGrid.View.React.GridBandView)

local function renderItem(p1, _, _, FocusRef, ImpressionStamp)
	-- upvalues: TypedReactModule (copy), SduiCollectionItemFrameViewModule (copy)
	return TypedReactModule.createElement(SduiCollectionItemFrameViewModule, {
		record = p1.record,
		node = p1.node,
		size = UDim2.fromScale(1, 1),
		innerWrapperSize = p1.innerWrapperSize,
		focusRef = FocusRef,
		impressionStamp = ImpressionStamp
	}), ""
end

return function(p1)
	-- upvalues: GridBandViewModule (copy), TypedReactModule (copy), renderItem (copy)
	return TypedReactModule.createElement(GridBandViewModule, {
		band = p1.band,
		renderItem = renderItem,
		isListRow = p1.isListRow
	})
end