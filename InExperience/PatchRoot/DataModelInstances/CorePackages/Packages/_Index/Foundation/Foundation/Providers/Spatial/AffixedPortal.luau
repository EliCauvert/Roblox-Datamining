local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local AffixedEdgeModule = require(Foundation.Enums.AffixedEdge)
local SpatialContextsModule = require(script.Parent.SpatialContexts)
local ViewModule = require(Foundation.Components.View)
local UseAffixedInsetsModule = require(script.Parent.useAffixedInsets)
local UseAffixedSlotModule = require(script.Parent.useAffixedSlot)
local UseOverlayModule = require(Foundation.Providers.Overlay.useOverlay)
local config = {
	[AffixedEdgeModule.Top] = "anchor-top-left auto-y",
	[AffixedEdgeModule.Bottom] = "anchor-bottom-left size-full-0 auto-y",
	[AffixedEdgeModule.Start] = "col align-y-center anchor-top-left size-0-full auto-x",
	[AffixedEdgeModule.End] = "col align-y-center anchor-top-right size-0-full auto-x"
}

local function getHolderPosition(Edge, YOffset, XOffset): UDim2
	-- upvalues: AffixedEdgeModule (copy)
	return if Edge == AffixedEdgeModule.Top then UDim2.fromOffset(XOffset, YOffset) elseif Edge == AffixedEdgeModule.Bottom then UDim2.new(0, 0, 1, -YOffset) elseif Edge == AffixedEdgeModule.Start then UDim2.fromOffset(YOffset, 0) else UDim2.new(1, -YOffset, 0, 0)
end

local function AffixedContent(p1)
	-- upvalues: ReactModule (copy), UseAffixedSlotModule (copy), UseAffixedInsetsModule (copy), AffixedEdgeModule (copy), ReactRobloxModule (copy), ViewModule (copy), getHolderPosition (copy), config (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseAffixedSlotModuleResult = UseAffixedSlotModule(p1.edge, p1.order)
	local UseAffixedInsetsModuleResult = UseAffixedInsetsModule()
	local IsEdgeMatch: boolean = p1.edge == AffixedEdgeModule.Top or p1.edge == AffixedEdgeModule.Bottom
	local UseResult = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseAffixedSlotModuleResult (copy), IsEdgeMatch (copy)
		UseAffixedSlotModuleResult.reportSize(if IsEdgeMatch then Frame.AbsoluteSize.Y else Frame.AbsoluteSize.X)
	end, { UseAffixedSlotModuleResult.reportSize, IsEdgeMatch })
	ReactModule.useLayoutEffect(function()
		-- upvalues: p1 (copy), UseAffixedSlotModuleResult (copy), UseRefResult (copy), UseResult (copy)
		if p1.size ~= nil then
			UseAffixedSlotModuleResult.reportSize(p1.size)
			
			return
		end
		if UseRefResult.current ~= nil then
			UseResult(UseRefResult.current)
		end
	end, {
		p1.size,
		UseAffixedSlotModuleResult.reportSize,
		UseResult
	})
	
	return ReactRobloxModule.createPortal(ReactModule.createElement(ViewModule, {
		tag = "size-full",
		ZIndex = UseAffixedSlotModuleResult.zIndex,
		testId = `{p1.testId}--affixed-host`
	}, {
		Holder = ReactModule.createElement(ViewModule, {
			ref = UseRefResult,
			Position = getHolderPosition(p1.edge, UseAffixedSlotModuleResult.offset, UseAffixedInsetsModuleResult.left),
			Size = if p1.edge == AffixedEdgeModule.Top then UDim2.new(1, -(UseAffixedInsetsModuleResult.left + UseAffixedInsetsModuleResult.right), 0, 0) else nil,
			tag = config[p1.edge],
			onAbsoluteSizeChanged = if p1.size == nil then UseResult else nil,
			testId = `{p1.testId}--affixed-holder`
		}, p1.children)
	}), p1.overlay)
end

local function AffixedOverlay(p1)
	-- upvalues: UseOverlayModule (copy), ReactModule (copy), AffixedContent (copy)
	local UseOverlayModuleResult = UseOverlayModule()
	
	return if UseOverlayModuleResult == nil then p1.children else ReactModule.createElement(AffixedContent, {
		edge = p1.edge,
		order = p1.order,
		size = p1.size,
		testId = p1.testId,
		overlay = UseOverlayModuleResult
	}, p1.children)
end

return function(p1)
	-- upvalues: ReactModule (copy), SpatialContextsModule (copy), AffixedOverlay (copy)
	local UseContextResult = ReactModule.useContext(SpatialContextsModule.ManagerContext)
	local Owner = ReactModule.useContext(SpatialContextsModule.OwnerContext).owner
	
	return if p1.isAffixed == false or UseContextResult == nil or Owner ~= nil then p1.children else ReactModule.createElement(AffixedOverlay, {
		edge = p1.edge,
		order = p1.order,
		size = p1.size,
		testId = p1.testId
	}, p1.children)
end