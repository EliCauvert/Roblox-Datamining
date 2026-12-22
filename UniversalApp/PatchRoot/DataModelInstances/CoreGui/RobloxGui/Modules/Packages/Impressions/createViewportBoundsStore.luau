local Parent = script:FindFirstAncestor("Impressions").Parent
local SignalsModule = require(Parent.Signals)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local BoundsModule = require(Parent.Geometry.Bounds)
local ImpressionsScreenBoundsRegistry = require(Parent.Host.hostScoped)("Impressions.screenBoundsRegistry", function(_)
	local ByContent = {}
	local ByPane = {}
	
	return {
		byContent = ByContent,
		byPane = ByPane,
		dispose = function()
			-- upvalues: ByContent (copy), ByPane (copy)
			table.clear(ByContent)
			table.clear(ByPane)
		end
	}
end)

local function _(p1, p2)
	-- upvalues: BoundsModule (copy)
	return BoundsModule.intersect(p1, p2, "exclusive") or BoundsModule.EMPTY
end

local function boundsEqual(p1, p2)
	-- upvalues: BoundsModule (copy)
	return if p1 == nil or p2 == nil then p1 == p2 else BoundsModule.equals(p1, p2)
end

local function getGuiAncestors(p1)
	local List = {}
	local Parent = p1.Parent
	while Parent and (Parent ~= game and Parent:IsA("GuiObject")) do
		table.insert(List, Parent)
		Parent = Parent.Parent
	end
	return List
end

local _ = function(Frame)
	return Frame.ClipsDescendants or Frame:GetStyled("ClipsDescendants") == true
end

local function computeClipBounds(Frames)
	-- upvalues: BoundsModule (copy)
	local Exclusive = nil
	
	for _, frame in Frames do
		if frame.ClipsDescendants or frame:GetStyled("ClipsDescendants") == true then
			local FromPositionSizeResult = BoundsModule.fromPositionSize(frame.AbsolutePosition, frame.AbsoluteSize)
			
			if Exclusive then
				Exclusive = BoundsModule.intersect(Exclusive, FromPositionSizeResult, "exclusive") or BoundsModule.EMPTY
			else
				Exclusive = FromPositionSizeResult
			end
		end
	end
	return Exclusive
end

local function watchClipAncestors(Frame, Callback)
	-- upvalues: computeClipBounds (copy), getGuiAncestors (copy), HostFlagsModule (copy)
	local List = {}
	local Frames = {}
	local DeferredThread = nil
	
	local function _()
		-- upvalues: DeferredThread (ref)
		if DeferredThread then
			task.cancel(DeferredThread)
			DeferredThread = nil
		end
	end
	
	local _ = function()
		-- upvalues: DeferredThread (ref), Callback (copy), computeClipBounds (upval), Frames (ref)
		if not DeferredThread then
			DeferredThread = task.defer(function()
				-- upvalues: DeferredThread (upval), Callback (upval), computeClipBounds (upval), Frames (upval)
				DeferredThread = nil
				Callback((computeClipBounds(Frames)))
			end)
			
			return
		end
	end
	
	local function disconnectAncestorConnections()
		-- upvalues: List (ref)
		for _, Connection in List do
			if Connection.Connected then
				Connection:Disconnect()
			end
		end
		List = {}
	end
	
	local function connectToAncestors()
		-- upvalues: DeferredThread (ref), disconnectAncestorConnections (copy), Frames (ref), getGuiAncestors (upval), Frame (copy), Callback (copy), computeClipBounds (upval), List (ref), connectToAncestors (copy), HostFlagsModule (upval)
		if DeferredThread then
			task.cancel(DeferredThread)
			DeferredThread = nil
		end
		disconnectAncestorConnections()
		Frames = getGuiAncestors(Frame)
		Callback((computeClipBounds(Frames)))
		
		for _, frame in Frames do
			table.insert(List, frame:GetPropertyChangedSignal("ClipsDescendants"):Connect(function()
				-- upvalues: connectToAncestors (upval)
				connectToAncestors()
			end))
			table.insert(List, (frame:GetStyledPropertyChangedSignal("ClipsDescendants"):Connect(function()
				-- upvalues: connectToAncestors (upval)
				connectToAncestors()
			end)))
			
			if frame.ClipsDescendants or frame:GetStyled("ClipsDescendants") == true then
				local AbsolutePosition = frame.AbsolutePosition
				table.insert(List, frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
					-- upvalues: frame (copy), HostFlagsModule (upval), AbsolutePosition (ref), DeferredThread (upval), Callback (upval), computeClipBounds (upval), Frames (upval)
					local AbsolutePosition1 = frame.AbsolutePosition
					local FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold = HostFlagsModule().FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold
					local AbsolutePositionDelta = AbsolutePosition1 - AbsolutePosition
					
					if math.abs(AbsolutePositionDelta.X) < FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold and math.abs(AbsolutePositionDelta.Y) < FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold then return end
					AbsolutePosition = AbsolutePosition1
					
					if not DeferredThread then
						DeferredThread = task.defer(function()
							-- upvalues: DeferredThread (upval), Callback (upval), computeClipBounds (upval), Frames (upval)
							DeferredThread = nil
							Callback((computeClipBounds(Frames)))
						end)
						
						return
					end
				end))
				local AbsoluteSize = frame.AbsoluteSize
				table.insert(List, frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					-- upvalues: frame (copy), HostFlagsModule (upval), AbsoluteSize (ref), DeferredThread (upval), Callback (upval), computeClipBounds (upval), Frames (upval)
					local AbsoluteSize1 = frame.AbsoluteSize
					local FIntLuaAppViewportBoundsScreenSizeThreshold = HostFlagsModule().FIntLuaAppViewportBoundsScreenSizeThreshold
					local AbsoluteSizeDelta = AbsoluteSize1 - AbsoluteSize
					
					if math.abs(AbsoluteSizeDelta.X) < FIntLuaAppViewportBoundsScreenSizeThreshold and math.abs(AbsoluteSizeDelta.Y) < FIntLuaAppViewportBoundsScreenSizeThreshold then return end
					AbsoluteSize = AbsoluteSize1
					
					if not DeferredThread then
						DeferredThread = task.defer(function()
							-- upvalues: DeferredThread (upval), Callback (upval), computeClipBounds (upval), Frames (upval)
							DeferredThread = nil
							Callback((computeClipBounds(Frames)))
						end)
						
						return
					end
				end))
			end
		end
	end
	
	connectToAncestors()
	local AncestryChangedConnection = Frame.AncestryChanged:Connect(function()
		-- upvalues: connectToAncestors (copy)
		connectToAncestors()
	end)
	
	return function()
		-- upvalues: DeferredThread (ref), AncestryChangedConnection (copy), disconnectAncestorConnections (copy)
		if DeferredThread then
			task.cancel(DeferredThread)
			DeferredThread = nil
		end
		AncestryChangedConnection:Disconnect()
		disconnectAncestorConnections()
	end
end

local function followContainer(Frame: Frame, Callback1, Callback, p2)
	-- upvalues: BoundsModule (copy), SignalsModule (copy), HostFlagsModule (copy), watchClipAncestors (copy)
	local AbsolutePosition = Frame.AbsolutePosition
	local AbsoluteSize = Frame.AbsoluteSize
	local AbsolutePosition1 = AbsolutePosition
	local AbsoluteSize1 = AbsoluteSize
	
	local function _()
		-- upvalues: Callback (copy), BoundsModule (upval), AbsolutePosition (ref), AbsoluteSize (ref)
		Callback(BoundsModule.fromPositionSize(AbsolutePosition, AbsoluteSize))
	end
	
	local Effect = SignalsModule.createEffect(function(p3)
		-- upvalues: Callback1 (copy), AbsolutePosition (ref), Frame (copy), AbsoluteSize (ref), AbsolutePosition1 (ref), AbsoluteSize1 (ref), Callback (copy), BoundsModule (upval)
		Callback1(p3)
		AbsolutePosition = Frame.AbsolutePosition
		AbsoluteSize = Frame.AbsoluteSize
		AbsolutePosition1 = AbsolutePosition
		AbsoluteSize1 = AbsoluteSize
		Callback(BoundsModule.fromPositionSize(AbsolutePosition, AbsoluteSize))
	end)
	local Connection = Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
		-- upvalues: AbsolutePosition (ref), Frame (copy), HostFlagsModule (upval), AbsolutePosition1 (ref), Callback (copy), BoundsModule (upval), AbsoluteSize (ref)
		AbsolutePosition = Frame.AbsolutePosition
		local FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold = HostFlagsModule().FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold
		local AbsolutePositionDelta = AbsolutePosition - AbsolutePosition1
		
		if math.abs(AbsolutePositionDelta.X) >= FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold or math.abs(AbsolutePositionDelta.Y) >= FIntLuaAppUpdateImpressionsViewportBoundsPositionThreshold then
			AbsolutePosition1 = AbsolutePosition
			Callback(BoundsModule.fromPositionSize(AbsolutePosition, AbsoluteSize))
			
			return
		end
	end)
	local Connection1 = Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		-- upvalues: AbsoluteSize (ref), Frame (copy), HostFlagsModule (upval), AbsoluteSize1 (ref), Callback (copy), BoundsModule (upval), AbsolutePosition (ref)
		AbsoluteSize = Frame.AbsoluteSize
		local FIntLuaAppViewportBoundsScreenSizeThreshold = HostFlagsModule().FIntLuaAppViewportBoundsScreenSizeThreshold
		local AbsoluteSizeDelta = AbsoluteSize - AbsoluteSize1
		
		if math.abs(AbsoluteSizeDelta.X) >= FIntLuaAppViewportBoundsScreenSizeThreshold or math.abs(AbsoluteSizeDelta.Y) >= FIntLuaAppViewportBoundsScreenSizeThreshold then
			AbsoluteSize1 = AbsoluteSize
			Callback(BoundsModule.fromPositionSize(AbsolutePosition, AbsoluteSize))
			
			return
		end
	end)
	local WatchClipAncestorsResult = if p2 then watchClipAncestors(Frame, p2) else function() end
	
	return function()
		-- upvalues: Effect (copy), Connection (copy), Connection1 (copy), WatchClipAncestorsResult (ref)
		Effect()
		Connection:Disconnect()
		Connection1:Disconnect()
		WatchClipAncestorsResult()
	end
end

local function screenSizeBoundsEqual(p2, p3): boolean
	-- upvalues: HostFlagsModule (copy)
	local FIntLuaAppViewportBoundsScreenSizeThreshold = HostFlagsModule().FIntLuaAppViewportBoundsScreenSizeThreshold
	
	return math.abs(p2.max.X - p3.max.X) < FIntLuaAppViewportBoundsScreenSizeThreshold and (math.abs(p2.max.Y - p3.max.Y) < FIntLuaAppViewportBoundsScreenSizeThreshold and p2.min.X == p3.min.X) and p2.min.Y == p3.min.Y
end

local function acquireScreenBounds(Callback)
	-- upvalues: ImpressionsScreenBoundsRegistry (copy), SignalsModule (copy), screenSizeBoundsEqual (copy)
	local ByContent = ImpressionsScreenBoundsRegistry.get().byContent
	local ByContentEntry = ByContent[Callback]
	
	if ByContentEntry == nil then
		ByContentEntry = {
			uses = 0,
			bounds = SignalsModule.createComputed(function(p2)
				-- upvalues: Callback (copy)
				return Callback(p2)
			end, screenSizeBoundsEqual)
		}
		ByContent[Callback] = ByContentEntry
	end
	ByContentEntry.uses += 1
	local Flag = false
	
	return ByContentEntry.bounds, function()
		-- upvalues: Flag (ref), ByContentEntry (copy), ByContent (copy), Callback (copy)
		if Flag then return end
		Flag = true
		ByContentEntry.uses -= 1
		
		if ByContentEntry.uses == 0 and ByContent[Callback] == ByContentEntry then
			ByContent[Callback] = nil
		end
	end
end

local function acquirePaneScreenBounds(Key, Callback)
	-- upvalues: acquireScreenBounds (copy), ImpressionsScreenBoundsRegistry (copy), SignalsModule (copy), BoundsModule (copy), boundsEqual (copy)
	local AcquireScreenBoundsResult, AcquireScreenBoundsResult2 = acquireScreenBounds(Key)
	
	if Callback == nil then
		return AcquireScreenBoundsResult, AcquireScreenBoundsResult, AcquireScreenBoundsResult2
	end
	local ByPane = ImpressionsScreenBoundsRegistry.get().byPane
	local ByPaneEntry = ByPane[Callback]
	
	if ByPaneEntry == nil then
		ByPaneEntry = {}
		ByPane[Callback] = ByPaneEntry
	end
	local ByPaneEntry1 = ByPaneEntry[Key]
	
	if ByPaneEntry1 == nil then
		ByPaneEntry1 = {
			uses = 0,
			bounds = SignalsModule.createComputed(function(p2)
				-- upvalues: AcquireScreenBoundsResult (copy), Callback (copy), BoundsModule (upval)
				return BoundsModule.intersect(AcquireScreenBoundsResult(p2), Callback(p2), "exclusive") or BoundsModule.EMPTY
			end, boundsEqual)
		}
		ByPaneEntry[Key] = ByPaneEntry1
	end
	ByPaneEntry1.uses += 1
	local Flag = false
	
	return ByPaneEntry1.bounds, AcquireScreenBoundsResult, function()
		-- upvalues: Flag (ref), ByPaneEntry1 (copy), ByPaneEntry (copy), Key (copy), ByPane (copy), Callback (copy), AcquireScreenBoundsResult2 (copy)
		if Flag then return end
		Flag = true
		ByPaneEntry1.uses -= 1
		
		if ByPaneEntry1.uses == 0 and ByPaneEntry[Key] == ByPaneEntry1 then
			ByPaneEntry[Key] = nil
			
			if next(ByPaneEntry) == nil and ByPane[Callback] == ByPaneEntry then
				ByPane[Callback] = nil
			end
		end
		AcquireScreenBoundsResult2()
	end
end

return function(p2, p3, Callback3, p4)
	-- upvalues: acquirePaneScreenBounds (copy), SignalsModule (copy), BoundsModule (copy), boundsEqual (copy), followContainer (copy)
	local AcquirePaneScreenBoundsResult, AcquirePaneScreenBoundsResult2, AcquirePaneScreenBoundsResult3 = acquirePaneScreenBounds(p2, p3)
	
	if Callback3 == nil then
		return {
			getBounds = AcquirePaneScreenBoundsResult,
			getScreenBounds = AcquirePaneScreenBoundsResult2,
			destroy = function() end,
			release = AcquirePaneScreenBoundsResult3
		}
	end
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Callback = nil
	local Callback2 = nil
	
	if p4 then
		Callback, Callback2 = SignalsModule.createSignal(nil)
	end
	local Callback1: (() -> ())? = nil
	
	local function _()
		-- upvalues: Callback1 (ref)
		if Callback1 then
			Callback1()
			Callback1 = nil
		end
	end
	
	local function setContainer(Frame: Frame)
		-- upvalues: Callback1 (ref), Callback2 (ref), Signal2 (copy), BoundsModule (upval), followContainer (upval), AcquirePaneScreenBoundsResult (copy)
		if Callback1 then
			Callback1()
			Callback1 = nil
		end
		if Callback2 then
			Callback2(nil)
		end
		if Frame == nil then
			Signal2(nil)
			
			return
		else
			Signal2(BoundsModule.fromPositionSize(Frame.AbsolutePosition, Frame.AbsoluteSize))
			Callback1 = followContainer(Frame, AcquirePaneScreenBoundsResult, Signal2, Callback2)
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p5)
		-- upvalues: setContainer (copy), Callback3 (copy)
		setContainer(Callback3(p5))
	end)
	
	return {
		getBounds = SignalsModule.createComputed(function(p5)
			-- upvalues: Signal (copy), AcquirePaneScreenBoundsResult (copy), BoundsModule (upval), Callback (ref)
			local SignalResult = Signal(p5)
			
			if SignalResult == nil then
				return AcquirePaneScreenBoundsResult(p5)
			end
			local Exclusive = BoundsModule.intersect(SignalResult, AcquirePaneScreenBoundsResult(p5), "exclusive") or BoundsModule.EMPTY
			local CallbackResult = if Callback then Callback(p5) else nil
			local Exclusive1 = nil
			
			if CallbackResult then
				Exclusive1 = BoundsModule.intersect(Exclusive, CallbackResult, "exclusive")
				
				if not Exclusive1 then
					return BoundsModule.EMPTY
				end
			else
				Exclusive1 = Exclusive
			end
			return Exclusive1
		end, boundsEqual),
		getScreenBounds = AcquirePaneScreenBoundsResult2,
		destroy = function()
			-- upvalues: Effect (copy), Callback1 (ref)
			Effect()
			
			if Callback1 then
				Callback1()
				Callback1 = nil
			end
		end,
		release = AcquirePaneScreenBoundsResult3
	}
end