local Parent = script:FindFirstAncestor("SduiPage").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local TraversalModule = require(Parent.AppFocus.traversal)
local SduiPageErrorsModule = require(Parent.SduiPage.Generated.SduiPageErrors)
local UseImpressionsFrameModule = require(Parent.Impressions.View.React.useImpressionsFrame)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local SduiErrorComponentModule = require(Parent.SduiRenderer.View.React.SduiErrorComponent)

local function RowFrame(p1)
	-- upvalues: UseImpressionsFrameModule (copy), TraversalModule (copy), TypedReactModule (copy)
	local GroupFramePropsResult = if p1.isListRow == true then TraversalModule.groupFrameProps({ left = p1.left, right = p1.right }) else {}
	GroupFramePropsResult.ref = UseImpressionsFrameModule(p1.stamp, p1.index or 0, p1.stamp ~= nil)
	GroupFramePropsResult.Size = UDim2.new(1, 0, 0, 0)
	GroupFramePropsResult.AutomaticSize = Enum.AutomaticSize.Y
	GroupFramePropsResult.BackgroundTransparency = 1
	GroupFramePropsResult.BorderSizePixel = 0
	
	return TypedReactModule.createElement("Frame", GroupFramePropsResult, p1.children)
end

return TypedReactModule.memo(function(p1)
	-- upvalues: GetSduiComponentViewsModule (copy), SduiPageErrorsModule (copy), SduiErrorsModule (copy), TypedReactModule (copy), RowFrame (copy), SduiErrorComponentModule (copy)
	local GetResult = GetSduiComponentViewsModule().get(p1.componentType)
	
	local function _(Children)
		-- upvalues: p1 (copy)
		return {
			children = Children,
			stamp = p1.impressionStamp,
			index = p1.impressionIndex,
			isListRow = p1.isListRow == true and p1.band == nil or nil,
			left = p1.selectionBehaviorLeft,
			right = p1.selectionBehaviorRight
		}
	end
	
	local ListRowView = if GetResult == nil or GetResult.listRowViews == nil then nil else GetResult.listRowViews[p1.kind]
	
	if ListRowView == nil then
		SduiPageErrorsModule.report("noComponentRegistered", SduiErrorsModule.SduiErrorType.NoComponentRegistered, { name = "SduiListRow", componentType = p1.kind })
		
		return TypedReactModule.createElement(RowFrame, {
			children = TypedReactModule.createElement(SduiErrorComponentModule),
			stamp = p1.impressionStamp,
			index = p1.impressionIndex,
			isListRow = p1.isListRow == true and p1.band == nil or nil,
			left = p1.selectionBehaviorLeft,
			right = p1.selectionBehaviorRight
		})
	end
	local Element = nil
	local Band = p1.band
	local ViewModel = p1.viewModel
	
	if Band == nil then
		if ViewModel == nil then
			return TypedReactModule.createElement(RowFrame, {
				children = nil,
				stamp = p1.impressionStamp,
				index = p1.impressionIndex,
				isListRow = p1.isListRow == true and p1.band == nil or nil,
				left = p1.selectionBehaviorLeft,
				right = p1.selectionBehaviorRight
			})
		end
		Element = TypedReactModule.createElement(ListRowView, { viewModel = ViewModel, isListRow = p1.isListRow })
	else
		Element = TypedReactModule.createElement(ListRowView, { band = Band, isListRow = p1.isListRow })
	end
	return TypedReactModule.createElement(RowFrame, {
		children = Element,
		stamp = p1.impressionStamp,
		index = p1.impressionIndex,
		isListRow = p1.isListRow == true and p1.band == nil or nil,
		left = p1.selectionBehaviorLeft,
		right = p1.selectionBehaviorRight
	})
end)