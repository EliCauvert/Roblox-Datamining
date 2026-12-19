local Parent = script:FindFirstAncestor("SduiPage").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local TraversalModule = require(Parent.AppFocus.traversal)
local UseImpressionsFrameModule = require(Parent.Impressions.View.React.useImpressionsFrame)

return TypedReactModule.memo(function(p1)
	-- upvalues: UseImpressionsFrameModule (copy), TypedReactModule (copy), TraversalModule (copy), SduiNodeModule (copy)
	local Row = p1.row
	local UseImpressionsFrameModuleResult = UseImpressionsFrameModule(Row.impressionStamp, Row.impressionIndex or 0, Row.isImpressionEnabled == true)
	local RefFunction = Row.ref
	local GroupFramePropsResult = TraversalModule.groupFrameProps({
		left = Row.selectionBehaviorLeft,
		right = Row.selectionBehaviorRight
	})
	GroupFramePropsResult.ref = TypedReactModule.useMemo(function()
		-- upvalues: UseImpressionsFrameModuleResult (copy), RefFunction (copy)
		return function(p2)
			-- upvalues: UseImpressionsFrameModuleResult (upval), RefFunction (upval)
			UseImpressionsFrameModuleResult(p2)
			
			if RefFunction ~= nil then
				RefFunction(p2)
			end
		end
	end, { UseImpressionsFrameModuleResult, RefFunction })
	GroupFramePropsResult.Size = UDim2.new(1, 0, 0, 0)
	GroupFramePropsResult.AutomaticSize = Enum.AutomaticSize.Y
	GroupFramePropsResult.BackgroundTransparency = 1
	GroupFramePropsResult.BorderSizePixel = 0
	GroupFramePropsResult.LayoutOrder = Row.frameLayoutOrder
	GroupFramePropsResult.ZIndex = Row.frameZIndex
	
	return TypedReactModule.createElement("Frame", GroupFramePropsResult, {
		Item = if Row.node then TypedReactModule.createElement(SduiNodeModule, { node = Row.node }) else nil
	})
end)