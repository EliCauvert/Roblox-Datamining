local Parent = script:FindFirstAncestor("Components").Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseImpressionsFrameModule = require(Parent.Impressions.View.React.useImpressionsFrame)

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), SduiNodeModule (copy), UseImpressionsFrameModule (copy)
	local Record = p1.record
	local InnerWrapperSize = p1.innerWrapperSize
	local Node = p1.node
	local Config = if Node then {
		Content = TypedReactModule.createElement(SduiNodeModule, { node = Node })
	} else nil
	local HasNode = Node ~= nil
	local CarouselIndex = p1.carouselIndex
	local UseImpressionsFrameModuleResult = UseImpressionsFrameModule(p1.impressionStamp, CarouselIndex or Record.index, HasNode)
	local RefFunction = Record.ref
	local FocusRef = p1.focusRef
	local HasInnerWrapperSize = InnerWrapperSize ~= nil
	local Callback = if HasInnerWrapperSize then nil else FocusRef
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseImpressionsFrameModuleResult (copy), RefFunction (copy), Callback (copy)
		UseImpressionsFrameModuleResult(p2)
		
		if RefFunction then
			RefFunction(p2)
		end
		if Callback then
			Callback(p2)
		end
	end, {
		UseImpressionsFrameModuleResult,
		RefFunction or false,
		Callback or false
	})
	
	return TypedReactModule.createElement("Frame", {
		ref = if HasInnerWrapperSize then FocusRef else UseResult,
		Size = p1.size,
		AnchorPoint = p1.anchorPoint,
		Position = p1.position,
		LayoutOrder = p1.layoutOrder or (CarouselIndex or Record.index),
		ZIndex = if CarouselIndex then -CarouselIndex else Record.zIndex,
		AutomaticSize = Record.automaticSize,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		[TypedReactModule.Tag] = Record.tag
	}, if InnerWrapperSize == nil then Config else {
		InnerWrapper = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ref = UseResult,
			Size = InnerWrapperSize,
			Position = UDim2.fromScale(0, 0)
		}, Config)
	})
end)