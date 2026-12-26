-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.6ms ]]

local CollectionService = game:GetService("CollectionService")
local Parent = script:FindFirstAncestor("Impressions").Parent
local RoactModule = require(Parent.Roact)
local ArgCheckModule = require(Parent.ArgCheck)
local TModule = require(Parent.t)
local SharedFlagsModule = require(Parent.SharedFlags)
local ConstantsModule = require(script.Parent.Constants)
local FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions = SharedFlagsModule.FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions
local FFlagLuaAppSduiGameDwell = SharedFlagsModule.FFlagLuaAppSduiGameDwell
local LuaAppImpressionsSkipHiddenItems = game:DefineFastFlag("LuaAppImpressionsSkipHiddenItems", false)
local ImpressionsDetectorWithoutNavigation = RoactModule.PureComponent:extend("ImpressionsDetectorWithoutNavigation")
ImpressionsDetectorWithoutNavigation.validateProps = TModule.strictInterface({
	scanDebounceSeconds = TModule.optional(TModule.number),
	viewFillPercent = TModule.optional(TModule.number),
	parentRef = TModule.optional(TModule.table),
	impressionsTag = TModule.string,
	onRequestImpressionsSignal = TModule.table,
	viewPortBounds = TModule.strictInterface({ min = TModule.Vector2, max = TModule.Vector2 }),
	viewPortFillBounds = if FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions then TModule.optional(TModule.strictInterface({ min = TModule.Vector2, max = TModule.Vector2 })) else nil,
	filterImpressionFunc = TModule.optional(TModule.callback),
	onImpressionsDetected = TModule.union(TModule.callback, TModule.table),
	skipZeroSizes = TModule.optional(TModule.boolean),
	visibilityObserver = if FFlagLuaAppSduiGameDwell then TModule.optional(TModule.table) else nil,
	isFocused = TModule.optional(TModule.boolean),
	navigation = TModule.optional(TModule.table)
})
ImpressionsDetectorWithoutNavigation.defaultProps = { scanDebounceSeconds = 1, viewFillPercent = 0.25 }

function ImpressionsDetectorWithoutNavigation.init(p1)
	-- upvalues: FFlagLuaAppSduiGameDwell (copy), LuaAppImpressionsSkipHiddenItems (copy)
	p1.isMounted = false
	p1.lastImpressionTick = nil
	p1.nextImpressionTick = nil
	
	if FFlagLuaAppSduiGameDwell then
		p1.visibilityObserverCleanup = nil
	end
	if LuaAppImpressionsSkipHiddenItems then
		p1.hiddenAncestorConnections = {}
	end
end

local function findHiddenAncestor(Gui, p1)
	local Guis = {}
	local Enabled = false
	local Gui1 = Gui
	local v1 = nil
	while Gui1 ~= nil and not Gui1:IsA("LayerCollector") do
		v1 = p1[Gui1]
		
		if v1 ~= nil then
			Enabled = v1
			break
		end
		table.insert(Guis, Gui1)
		
		if not Gui1:IsA("GuiObject") or Gui1.Visible then
			Gui1 = Gui1.Parent
			continue
		end
		Enabled = Gui1
		break
	end
	for _, Gui2 in Guis do
		p1[Gui2] = Enabled
	end
	return Enabled or nil
end

function ImpressionsDetectorWithoutNavigation._disconnectHiddenAncestors(p2)
	for _, HiddenAncestorConnection in p2.hiddenAncestorConnections do
		HiddenAncestorConnection:Disconnect()
	end
	table.clear(p2.hiddenAncestorConnections)
end

function ImpressionsDetectorWithoutNavigation._rescanWhenShown(p3, Key)
	local HiddenAncestorConnections = p3.hiddenAncestorConnections
	
	if HiddenAncestorConnections[Key] == nil then
		HiddenAncestorConnections[Key] = Key:GetPropertyChangedSignal("Visible"):Once(function()
			-- upvalues: HiddenAncestorConnections (copy), Key (copy), p3 (copy)
			HiddenAncestorConnections[Key] = nil
			game:GetService("RunService").Heartbeat:Once(function()
				-- upvalues: p3 (upval)
				p3:_requestImpressions()
			end)
		end)
	end
end

if FFlagLuaAppSduiGameDwell then
	function ImpressionsDetectorWithoutNavigation._attachVisibilityObserver(p3)
		if p3.props.visibilityObserver then
			p3.visibilityObserverCleanup = p3.props.visibilityObserver.attach(function()
				-- upvalues: p3 (copy)
				p3:_requestImpressions()
			end, p3.props.scanDebounceSeconds)
		end
	end
end
function ImpressionsDetectorWithoutNavigation._boundingBoxIntersectsView(p3, Frame: Frame): boolean
	-- upvalues: ArgCheckModule (copy)
	if not Frame then
		return false
	end
	local ViewPortBounds = p3.props.viewPortBounds
	ArgCheckModule.assert(ViewPortBounds ~= nil)
	
	if ViewPortBounds then
		local AbsolutePosition = Frame.AbsolutePosition
		local NewAbsolutePosition = AbsolutePosition + Frame.AbsoluteSize
		local IsXBelow: boolean = ViewPortBounds.min.X < NewAbsolutePosition.X and AbsolutePosition.X < ViewPortBounds.max.X
		local IsYBelow: boolean = ViewPortBounds.min.Y < NewAbsolutePosition.Y and AbsolutePosition.Y < ViewPortBounds.max.Y
		
		return if IsXBelow and IsYBelow then true else false
	else
		return false
	end
end

function ImpressionsDetectorWithoutNavigation._isInstanceVisible(p3, Frame: Frame): boolean
	-- upvalues: ArgCheckModule (copy), FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions (copy)
	if not p3:_boundingBoxIntersectsView(Frame) then
		return false
	end
	local ViewPortBounds = p3.props.viewPortBounds
	ArgCheckModule.assert(ViewPortBounds ~= nil)
	local ViewPortFillBounds = FFlagLuaAppUseScreenFillBoundsForFrameBoundsImpressions and p3.props.viewPortFillBounds or ViewPortBounds
	local MaxDelta = ViewPortFillBounds.max - ViewPortFillBounds.min
	
	if MaxDelta.X <= 0 or MaxDelta.Y <= 0 then
		return false
	end
	local ScaledMaxDelta = MaxDelta * p3.props.viewFillPercent
	ArgCheckModule.assert(ScaledMaxDelta.X > 0 and ScaledMaxDelta.Y > 0)
	
	if ScaledMaxDelta.X <= 0 or ScaledMaxDelta.Y <= 0 then
		return false
	end
	local AbsolutePosition: number = Frame.AbsolutePosition
	local AbsoluteSize: number = Frame.AbsoluteSize
	
	if p3.props.skipZeroSizes and (AbsoluteSize.X == 0 or AbsoluteSize.Y == 0) then
		return false
	end
	local NewAbsolutePosition = AbsolutePosition + AbsoluteSize / 2
	local NewAbsolutePosition1 = AbsolutePosition + AbsoluteSize
	local IsXBelow: boolean = ViewPortBounds.min.X < NewAbsolutePosition.X and NewAbsolutePosition.X < ViewPortBounds.max.X
	local IsYBelow: boolean = ViewPortBounds.min.Y < NewAbsolutePosition.Y and NewAbsolutePosition.Y < ViewPortBounds.max.Y
	
	if IsXBelow and IsYBelow then
		return true
	end
	local MaxResult = AbsolutePosition:Max(ViewPortBounds.min)
	local MinResultDelta = NewAbsolutePosition1:Min(ViewPortBounds.max) - MaxResult
	local IsXAbove = MinResultDelta.X >= ScaledMaxDelta.X
	
	if IsYBelow and IsXAbove then
		return true
	else
		local IsYAbove = MinResultDelta.Y >= ScaledMaxDelta.Y
		
		return if IsXBelow and IsYAbove then true elseif IsXAbove and IsYAbove then true else false
	end
end

function ImpressionsDetectorWithoutNavigation._calculateImpressions(p3)
	-- upvalues: LuaAppImpressionsSkipHiddenItems (copy), FFlagLuaAppSduiGameDwell (copy), CollectionService (copy), ConstantsModule (copy), findHiddenAncestor (copy), ArgCheckModule (copy)
	if not p3.isMounted then return end
	if p3.props.isFocused == false then return end
	p3.lastImpressionTick = tick()
	
	if LuaAppImpressionsSkipHiddenItems then
		p3:_disconnectHiddenAncestors()
	end
	if p3.props.parentRef ~= nil then
		local Current = p3.props.parentRef.current
		
		if Current == nil or not p3:_boundingBoxIntersectsView(Current) then
			if FFlagLuaAppSduiGameDwell and p3.props.visibilityObserver then
				p3.props.visibilityObserver.sample({}, Current ~= nil)
			end
			return
		end
	end
	local Attributes = {}
	local T = if FFlagLuaAppSduiGameDwell and p3.props.visibilityObserver then {} else nil
	local T1 = if LuaAppImpressionsSkipHiddenItems then {} else nil
	
	for _, Gui in ipairs((CollectionService:GetTagged(p3.props.impressionsTag))) do
		local Attribute = Gui:GetAttribute(ConstantsModule.ItemIndex)
		
		if Attribute then
			local IsInstanceVisible = Gui:IsA("GuiObject") and p3:_isInstanceVisible(Gui)
			
			if IsInstanceVisible and T1 ~= nil then
				local HiddenAncestor = findHiddenAncestor(Gui, T1)
				
				if HiddenAncestor ~= nil then
					p3:_rescanWhenShown(HiddenAncestor)
					IsInstanceVisible = false
				end
			end
			if IsInstanceVisible then
				if FFlagLuaAppSduiGameDwell and T then
					table.insert(T, Attribute)
				end
				if p3.props.filterImpressionFunc == nil or p3.props.filterImpressionFunc(Attribute) then
					table.insert(Attributes, Attribute)
				end
			end
		end
	end
	if FFlagLuaAppSduiGameDwell and T then
		p3.props.visibilityObserver.sample(T, true)
	end
	if #Attributes > 0 then
		ArgCheckModule.assert(p3.props.onImpressionsDetected ~= nil)
		p3.props.onImpressionsDetected(Attributes)
	end
end

function ImpressionsDetectorWithoutNavigation._requestImpressions(p4)
	-- upvalues: ArgCheckModule (copy)
	if not p4.isMounted then return end
	if p4.props.isFocused == false then return end
	if p4.nextImpressionTick ~= nil then return end
	if not p4.props.impressionsTag then return end
	local Delay = 0
	
	if p4.lastImpressionTick ~= nil then
		p4.nextImpressionTick = p4.lastImpressionTick + p4.props.scanDebounceSeconds
		Delay = p4.nextImpressionTick - tick()
	end
	if Delay > 0 then
		task.delay(Delay, function()
			-- upvalues: ArgCheckModule (upval), p4 (copy)
			ArgCheckModule.assert(p4.nextImpressionTick ~= nil and p4.nextImpressionTick < tick())
			p4.nextImpressionTick = nil
			p4:_calculateImpressions()
		end)
	else
		p4.nextImpressionTick = nil
		p4:_calculateImpressions()
	end
end

function ImpressionsDetectorWithoutNavigation:render()
	return nil
end

function ImpressionsDetectorWithoutNavigation.didMount(p4)
	-- upvalues: FFlagLuaAppSduiGameDwell (copy)
	p4.isMounted = true
	
	if FFlagLuaAppSduiGameDwell then
		p4:_attachVisibilityObserver()
	end
	p4:_requestImpressions()
	
	if p4.props.onRequestImpressionsSignal then
		p4.onRequestImpressionsConnection = p4.props.onRequestImpressionsSignal:connect(function()
			-- upvalues: p4 (copy)
			p4:_requestImpressions()
		end)
	end
end

function ImpressionsDetectorWithoutNavigation.willUnmount(p4)
	-- upvalues: LuaAppImpressionsSkipHiddenItems (copy), FFlagLuaAppSduiGameDwell (copy)
	p4.isMounted = false
	
	if LuaAppImpressionsSkipHiddenItems then
		p4:_disconnectHiddenAncestors()
	end
	if FFlagLuaAppSduiGameDwell and p4.visibilityObserverCleanup then
		p4.visibilityObserverCleanup("teardown")
		p4.visibilityObserverCleanup = nil
	end
	if p4.onRequestImpressionsConnection ~= nil then
		p4.onRequestImpressionsConnection:disconnect()
		p4.onRequestImpressionsConnection = nil
	end
end

function ImpressionsDetectorWithoutNavigation.didUpdate(p4, p5, _)
	-- upvalues: FFlagLuaAppSduiGameDwell (copy)
	if FFlagLuaAppSduiGameDwell then
		if p5.visibilityObserver == p4.props.visibilityObserver then
			if p4.props.visibilityObserver and p5.isFocused ~= p4.props.isFocused then
				p4.props.visibilityObserver.focusChanged(p4.props.isFocused ~= false)
			end
		else
			if p4.visibilityObserverCleanup then
				p4.visibilityObserverCleanup("collectionReplaced")
				p4.visibilityObserverCleanup = nil
			end
			p4:_attachVisibilityObserver()
		end
	end
	p4:_requestImpressions()
end

return ImpressionsDetectorWithoutNavigation