-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 21.7ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact08
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecyclerModule = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ScrollHostLifecyclePhaseModule = require(ViewRecyclerRoblox.RobloxAdapter.ScrollHostLifecyclePhase)
local AxisMapModule = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)

local function normalizeScrollOffset(Value: number, ViewportLength, ContentLength): number --[[ Line: 62 | Recovered 2 calls inlined by the compiler ]]
	return (math.clamp(Value, 0, (math.max(0, ContentLength - ViewportLength))))
end

return {
	new = function(p1)
		-- upvalues: ScrollHostLifecyclePhaseModule (copy), FFlagViewRecyclerReact084 (copy), FFlagViewRecyclerReact08 (copy), AxisMapModule (copy), ViewRecyclerModule (copy), RunService (copy), UserInputService (copy), normalizeScrollOffset (copy)
		local GetCurrentFunction = p1.getCurrent
		local Configuration = p1.getConfiguration()
		local Axis = Configuration.axis
		local Disconnected = ScrollHostLifecyclePhaseModule.Disconnected
		local Count = 0
		local ScrollFrame = nil
		local CanvasSize = nil
		CanvasSize = if FFlagViewRecyclerReact084 then nil elseif FFlagViewRecyclerReact08 then nil else nil
		local List = {}
		local Count1 = 0
		local ScrollOffset = nil
		local v1 = nil
		local ScrollOffset1 = if FFlagViewRecyclerReact084 then nil else nil
		local v2 = nil
		local CanvasOriginOffset = 0
		local Count2 = 0
		local HeartbeatConnection = nil
		local Tbl = {}
		local Flag = false
		local Count3 = 0
		local HeartbeatConnection1 = nil
		local ScrollFrame1 = nil
		local Axis1 = nil
		local v3 = nil
		local ViewportLength = nil
		local HeartbeatConnection2 = nil
		
		if FFlagViewRecyclerReact084 then
			ViewportLength = nil
			HeartbeatConnection2 = nil
		end
		local function sampleConfiguration()
			-- upvalues: Configuration (ref), p1 (copy)
			Configuration = p1.getConfiguration()
			
			return Configuration
		end
		
		local function resolveInstance(p2) --[[ Line: 118 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: p1 (copy)
			return p2 or p1.getInstance()
		end
		
		local function getViewportState(ScrollFrame)
			-- upvalues: p1 (copy), Configuration (ref), AxisMapModule (upval), resolveInstance (copy)
			local ResolveInstanceResult = resolveInstance(ScrollFrame)
			
			if ResolveInstanceResult == nil then
				return nil
			else
				local Axis = Configuration.axis
				
				return {
					scrollOffset = AxisMapModule.mainOf(ResolveInstanceResult.CanvasPosition, Axis),
					viewportLength = AxisMapModule.mainOf(ResolveInstanceResult.AbsoluteWindowSize, Axis),
					crossAxisLength = AxisMapModule.crossOf(ResolveInstanceResult.AbsoluteWindowSize, Axis)
				}
			end
		end
		
		local function setHostScrollOffset(X): boolean
			-- upvalues: p1 (copy), Configuration (ref), ViewRecyclerModule (upval)
			local _Instance = p1.getInstance()
			
			if _Instance == nil then
				return false
			else
				local CanvasPosition = _Instance.CanvasPosition
				_Instance.CanvasPosition = if Configuration.axis == ViewRecyclerModule.Axis.X then Vector2.new(X, CanvasPosition.Y) else Vector2.new(CanvasPosition.X, X)
				
				return true
			end
		end
		
		local function observeHostOffset(Programmatic, Offset) --[[ Line: 147 | Recovered 7 calls inlined by the compiler ]]
			-- upvalues: p1 (copy)
			p1.observeScrollOffset({ kind = Programmatic, offset = Offset })
		end
		
		local function getLogicalScrollOffset(ViewportState): number --[[ Line: 154 | Recovered 9 calls inlined by the compiler ]]
			-- upvalues: CanvasOriginOffset (ref), GetCurrentFunction (copy), normalizeScrollOffset (upval)
			return normalizeScrollOffset(ViewportState.scrollOffset - CanvasOriginOffset, ViewportState.viewportLength, GetCurrentFunction().contentLength)
		end
		
		local function notifyLogicalScrollOffset(Offset) --[[ Line: 162 | Recovered 9 calls inlined by the compiler ]]
			-- upvalues: Configuration (ref), v2 (ref)
			local OnScrollOffsetChangedFunction: (any) -> () = Configuration.onScrollOffsetChanged
			
			if OnScrollOffsetChangedFunction ~= nil and Offset ~= v2 then
				OnScrollOffsetChangedFunction(Offset)
				v2 = Offset
			end
		end
		
		local function setCanvasOriginOffset(Value, Enabled)
			-- upvalues: CanvasOriginOffset (ref), p1 (copy)
			if CanvasOriginOffset == Value then return end
			CanvasOriginOffset = Value
			local OnCanvasOriginMovedFunction: () -> () = p1.onCanvasOriginMoved
			
			if OnCanvasOriginMovedFunction ~= nil and Enabled ~= false then
				OnCanvasOriginMovedFunction()
			end
		end
		
		local function reportHostWrite(p2)
			-- upvalues: CanvasOriginOffset (ref), GetCurrentFunction (copy), ViewRecyclerModule (upval), p1 (copy), ScrollOffset (ref), v1 (ref), FFlagViewRecyclerReact084 (upval), ScrollOffset1 (ref), Configuration (ref), v2 (ref), notifyLogicalScrollOffset (copy), observeHostOffset (copy), getLogicalScrollOffset (copy)
			local LogicalScrollOffset: number = getLogicalScrollOffset(p2)
			observeHostOffset(ViewRecyclerModule.ScrollObservationKind.Programmatic, LogicalScrollOffset)
			ScrollOffset = p2.scrollOffset
			v1 = LogicalScrollOffset
			
			if FFlagViewRecyclerReact084 then
				ScrollOffset1 = p2.scrollOffset
				notifyLogicalScrollOffset(LogicalScrollOffset)
			end
		end
		
		local function publishCanvas(): number
			-- upvalues: GetCurrentFunction (copy), CanvasOriginOffset (ref), p1 (copy), ScrollFrame1 (ref), Axis1 (ref), Configuration (ref), v3 (ref), Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), AxisMapModule (upval), Count1 (ref), getViewportState (copy), setHostScrollOffset (copy), ViewRecyclerModule (upval), ScrollOffset (ref), v1 (ref), FFlagViewRecyclerReact084 (upval), ScrollOffset1 (ref), v2 (ref), notifyLogicalScrollOffset (copy), observeHostOffset (copy), getLogicalScrollOffset (copy), normalizeScrollOffset (upval)
			local Largest = math.max(0, GetCurrentFunction().contentLength + CanvasOriginOffset)
			local _Instance = p1.getInstance()
			
			if _Instance ~= nil then
				local IsAxisMatch: boolean = ScrollFrame1 == _Instance and Axis1 == Configuration.axis
				local Largest1 = if IsAxisMatch then v3 else nil
				
				if Largest1 == Largest then
					return Largest
				end
				if Disconnected == ScrollHostLifecyclePhaseModule.Synchronized and Largest1 ~= nil then
					if Largest1 <= Largest then
						Count1 += 1
						_Instance.CanvasSize = AxisMapModule.canvasSizeFor(Largest, Configuration.axis)
						Count1 -= 1
					else
						local ViewportState = getViewportState(_Instance)
						Count1 += 1
						_Instance.CanvasSize = AxisMapModule.canvasSizeFor(Largest, Configuration.axis)
						
						if ViewportState ~= nil then
							local NormalizeScrollOffsetResult: number = normalizeScrollOffset(ViewportState.scrollOffset, ViewportState.viewportLength, Largest)
							
							if NormalizeScrollOffsetResult ~= ViewportState.scrollOffset then
								setHostScrollOffset(NormalizeScrollOffsetResult)
								local Data = {
									scrollOffset = NormalizeScrollOffsetResult,
									viewportLength = ViewportState.viewportLength,
									crossAxisLength = ViewportState.crossAxisLength
								}
								local LogicalScrollOffset: number = getLogicalScrollOffset(Data)
								observeHostOffset(ViewRecyclerModule.ScrollObservationKind.Programmatic, LogicalScrollOffset)
								ScrollOffset = Data.scrollOffset
								v1 = LogicalScrollOffset
								
								if FFlagViewRecyclerReact084 then
									ScrollOffset1 = Data.scrollOffset
									notifyLogicalScrollOffset(LogicalScrollOffset)
								end
							end
						end
						Count1 -= 1
					end
				else
					_Instance.CanvasSize = AxisMapModule.canvasSizeFor(Largest, Configuration.axis)
				end
				ScrollFrame1 = _Instance
				Axis1 = Configuration.axis
				v3 = Largest
			end
			return Largest
		end
		
		local PublishViewportSize = if FFlagViewRecyclerReact084 then function(ViewportState)
			-- upvalues: ViewportLength (ref), p1 (copy)
			ViewportLength = ViewportState.viewportLength
			p1.setViewportSize(ViewportState.viewportLength, ViewportState.crossAxisLength)
		end else nil
		
		local function applyProgrammaticScrollOffset(ScrollOffset2)
			-- upvalues: Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), Count1 (ref), setHostScrollOffset (copy), p1 (copy), getViewportState (copy), CanvasOriginOffset (ref), GetCurrentFunction (copy), ViewRecyclerModule (upval), ScrollOffset (ref), v1 (ref), FFlagViewRecyclerReact084 (upval), ScrollOffset1 (ref), Configuration (ref), v2 (ref), notifyLogicalScrollOffset (copy), observeHostOffset (copy), getLogicalScrollOffset (copy)
			if Disconnected ~= ScrollHostLifecyclePhaseModule.Synchronized then return end
			assert(ScrollOffset2 == ScrollOffset2 and (ScrollOffset2 ~= math.huge and ScrollOffset2 ~= -math.huge), "ScrollHost: invalid offset")
			Count1 += 1
			setHostScrollOffset(ScrollOffset2)
			local ViewportState = getViewportState((p1.getInstance()))
			
			if ViewportState ~= nil then
				local LogicalScrollOffset: number = getLogicalScrollOffset(ViewportState)
				observeHostOffset(ViewRecyclerModule.ScrollObservationKind.Programmatic, LogicalScrollOffset)
				ScrollOffset = ViewportState.scrollOffset
				v1 = LogicalScrollOffset
				
				if FFlagViewRecyclerReact084 then
					ScrollOffset1 = ViewportState.scrollOffset
					notifyLogicalScrollOffset(LogicalScrollOffset)
				end
			end
			Count1 -= 1
		end
		
		local function stopIdleObservation() --[[ Line: 265 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: HeartbeatConnection (ref), Count2 (ref)
			if HeartbeatConnection ~= nil then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
			end
			Count2 = 0
		end
		
		local function stopRecentHostScroll() --[[ Line: 273 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Flag (ref), HeartbeatConnection1 (ref)
			Flag = false
			
			if HeartbeatConnection1 ~= nil then
				HeartbeatConnection1:Disconnect()
				HeartbeatConnection1 = nil
			end
		end
		
		local stopAnimationClock = nil
		local Callback1: ((any) -> ())? = nil
		local Callback: (() -> ())? = nil
		
		if FFlagViewRecyclerReact084 then
			stopAnimationClock = function()
				-- upvalues: HeartbeatConnection2 (ref)
				if HeartbeatConnection2 ~= nil then
					HeartbeatConnection2:Disconnect()
					HeartbeatConnection2 = nil
				end
			end
			
			Callback1 = function(p2)
				-- upvalues: Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), stopAnimationClock (ref), HeartbeatConnection2 (ref), RunService (upval), p1 (copy)
				if p2.animatedScrollTarget == nil or Disconnected ~= ScrollHostLifecyclePhaseModule.Synchronized then
					stopAnimationClock()
					
					return
				end
				if HeartbeatConnection2 == nil then
					HeartbeatConnection2 = RunService.Heartbeat:Connect(function(DeltaTime)
						-- upvalues: p1 (upval)
						p1.stepAnimatedScroll(DeltaTime)
					end)
				end
			end
			
			Callback = function()
				-- upvalues: HeartbeatConnection2 (ref), p1 (copy)
				if HeartbeatConnection2 ~= nil then
					p1.stopAnimatedScroll()
				end
			end
		end
		local function markRecentHostScroll()
			-- upvalues: Flag (ref), Count3 (ref), HeartbeatConnection1 (ref), RunService (upval), stopRecentHostScroll (copy)
			Flag = true
			Count3 = 0
			
			if HeartbeatConnection1 == nil then
				HeartbeatConnection1 = RunService.Heartbeat:Connect(function()
					-- upvalues: Count3 (upval), Flag (upval), HeartbeatConnection1 (upval), stopRecentHostScroll (upval)
					Count3 += 1
					
					if Count3 >= 2 then
						stopRecentHostScroll()
					end
				end)
			end
		end
		
		local function getScrollVelocity(ScrollingFrame)
			-- upvalues: AxisMapModule (upval), Configuration (ref)
			return AxisMapModule.mainOf(ScrollingFrame:GetScrollVelocity(), Configuration.axis)
		end
		
		local function isHostScrolling() --[[ Line: 327 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: Tbl (copy), p1 (copy), AxisMapModule (upval), Configuration (ref), Flag (ref)
			if next(Tbl) == nil then
				local _Instance = p1.getInstance()
				
				return _Instance ~= nil and (math.abs((AxisMapModule.mainOf(_Instance:GetScrollVelocity(), Configuration.axis))) >= 0.5 or Flag)
			else
				return true
			end
		end
		
		local function isAtLeadingScrollBoundary(): boolean --[[ Line: 341 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: p1 (copy), AxisMapModule (upval), Configuration (ref)
			local _Instance = p1.getInstance()
			
			return _Instance ~= nil and AxisMapModule.mainOf(_Instance.CanvasPosition, Configuration.axis) <= 0.5
		end
		
		local function settleCanvasOriginOffset(ScrollOffset)
			-- upvalues: CanvasOriginOffset (ref), HeartbeatConnection (ref), Count2 (ref), getViewportState (copy), GetCurrentFunction (copy), p1 (copy), applyProgrammaticScrollOffset (copy), publishCanvas (copy), Configuration (ref), v2 (ref), notifyLogicalScrollOffset (copy), stopIdleObservation (copy), getLogicalScrollOffset (copy)
			if CanvasOriginOffset == 0 then
				stopIdleObservation()
			else
				local ViewportState = getViewportState(nil)
				
				if ViewportState == nil then return end
				local ScrollOffset1 = ScrollOffset or getLogicalScrollOffset(ViewportState)
				local IsCanvasOriginOffsetAbove = CanvasOriginOffset > 0
				
				if CanvasOriginOffset ~= 0 then
					CanvasOriginOffset = 0
					local OnCanvasOriginMovedFunction: () -> () = p1.onCanvasOriginMoved
					
					if OnCanvasOriginMovedFunction ~= nil then
						OnCanvasOriginMovedFunction()
					end
				end
				if IsCanvasOriginOffsetAbove then
					applyProgrammaticScrollOffset(ScrollOffset1)
					publishCanvas()
				else
					publishCanvas()
					applyProgrammaticScrollOffset(ScrollOffset1)
				end
				notifyLogicalScrollOffset(ScrollOffset1)
				stopIdleObservation()
			end
		end
		
		local function observeUntilIdle()
			-- upvalues: HeartbeatConnection (ref), CanvasOriginOffset (ref), RunService (upval), Tbl (copy), p1 (copy), AxisMapModule (upval), Configuration (ref), Flag (ref), Count2 (ref), settleCanvasOriginOffset (copy), isHostScrolling (copy)
			if HeartbeatConnection == nil and CanvasOriginOffset ~= 0 then
				HeartbeatConnection = RunService.Heartbeat:Connect(function()
					-- upvalues: Tbl (upval), p1 (upval), AxisMapModule (upval), Configuration (upval), Flag (upval), Count2 (upval), settleCanvasOriginOffset (upval), isHostScrolling (upval)
					local v4 = isHostScrolling()
					if v4 then
						Count2 = 0
						
						return
					end
					Count2 += 1
					
					if Count2 >= 2 then
						settleCanvasOriginOffset(nil)
					end
				end)
			end
		end
		
		local function disconnectHost()
			-- upvalues: FFlagViewRecyclerReact084 (upval), Callback (ref), HeartbeatConnection (ref), Count2 (ref), Flag (ref), HeartbeatConnection1 (ref), List (copy), Tbl (copy), ScrollFrame (ref), CanvasSize (ref), FFlagViewRecyclerReact08 (upval), ScrollFrame1 (ref), Axis1 (ref), v3 (ref), ViewportLength (ref), ScrollOffset (ref), v1 (ref), ScrollOffset1 (ref), v2 (ref), CanvasOriginOffset (ref), p1 (copy), stopIdleObservation (copy), stopRecentHostScroll (copy)
			if FFlagViewRecyclerReact084 then
				Callback()
			end
			stopIdleObservation()
			stopRecentHostScroll()
			for _, Connection in List do
				Connection:Disconnect()
			end
			table.clear(List)
			table.clear(Tbl)
			local ScrollFrame2 = nil
			local CanvasSize1 = nil
			
			if FFlagViewRecyclerReact084 then
				ScrollFrame2 = ScrollFrame
				CanvasSize1 = CanvasSize
			else
				ScrollFrame2 = nil
				CanvasSize1 = nil
			end
			if if FFlagViewRecyclerReact084 then ScrollFrame2 ~= nil and CanvasSize1 ~= nil else FFlagViewRecyclerReact08 then
				if FFlagViewRecyclerReact084 then
					ScrollFrame2.CanvasSize = CanvasSize1
				else
					local ScrollFrame3 = ScrollFrame
					local CanvasSize2 = CanvasSize
					
					if ScrollFrame3 ~= nil and CanvasSize2 ~= nil then
						ScrollFrame3.CanvasSize = CanvasSize2
					end
					CanvasSize = nil
				end
			end
			if FFlagViewRecyclerReact084 then
				CanvasSize = nil
			end
			ScrollFrame = nil
			ScrollFrame1 = nil
			Axis1 = nil
			v3 = nil
			
			if FFlagViewRecyclerReact084 then
				ViewportLength = nil
			end
			ScrollOffset = nil
			v1 = nil
			
			if FFlagViewRecyclerReact084 then
				ScrollOffset1 = nil
			end
			v2 = nil
			
			if CanvasOriginOffset == 0 then return end
			CanvasOriginOffset = 0
			local OnCanvasOriginMovedFunction: () -> () = p1.onCanvasOriginMoved
			
			if OnCanvasOriginMovedFunction ~= nil then
				OnCanvasOriginMovedFunction()
			end
		end
		
		local function synchronizeViewport(ScrollFrame)
			-- upvalues: Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), getViewportState (copy), FFlagViewRecyclerReact084 (upval), PublishViewportSize (ref), p1 (copy), FFlagViewRecyclerReact08 (upval), Count1 (ref), CanvasOriginOffset (ref), GetCurrentFunction (copy), ViewRecyclerModule (upval), ScrollOffset (ref), v1 (ref), ScrollOffset1 (ref), Configuration (ref), v2 (ref), notifyLogicalScrollOffset (copy), observeHostOffset (copy), getLogicalScrollOffset (copy)
			if Disconnected ~= ScrollHostLifecyclePhaseModule.Synchronized then return end
			local ViewportState = getViewportState(ScrollFrame)
			
			if ViewportState == nil then return end
			if FFlagViewRecyclerReact084 then
				PublishViewportSize(ViewportState)
			else
				p1.setViewportSize(ViewportState.viewportLength, ViewportState.crossAxisLength)
				local ViewportState1 = if FFlagViewRecyclerReact08 then nil else getViewportState(ScrollFrame)
				
				if if FFlagViewRecyclerReact08 then Count1 == 0 else ViewportState1 ~= nil then
					if FFlagViewRecyclerReact08 then
						local ViewportState2 = getViewportState(ScrollFrame)
						
						if ViewportState2 ~= nil then
							ViewportState = ViewportState2
						end
						local LogicalScrollOffset: number = getLogicalScrollOffset(ViewportState)
						observeHostOffset(ViewRecyclerModule.ScrollObservationKind.Programmatic, LogicalScrollOffset)
						ScrollOffset = ViewportState.scrollOffset
						v1 = LogicalScrollOffset
						
						if FFlagViewRecyclerReact084 then
							ScrollOffset1 = ViewportState.scrollOffset
							notifyLogicalScrollOffset(LogicalScrollOffset)
						end
					else
						ViewportState = ViewportState1
					end
				end
			end
			if if FFlagViewRecyclerReact084 then Count1 == 0 else not FFlagViewRecyclerReact08 then
				if FFlagViewRecyclerReact084 then
					local ViewportState3 = getViewportState(ScrollFrame)
					
					if ViewportState3 ~= nil then
						ViewportState = ViewportState3
					end
				end
				local LogicalScrollOffset: number = getLogicalScrollOffset(ViewportState)
				observeHostOffset(ViewRecyclerModule.ScrollObservationKind.Programmatic, LogicalScrollOffset)
				ScrollOffset = ViewportState.scrollOffset
				v1 = LogicalScrollOffset
				
				if FFlagViewRecyclerReact084 then
					ScrollOffset1 = ViewportState.scrollOffset
					notifyLogicalScrollOffset(LogicalScrollOffset)
				end
			end
			local OnViewportChangedFunction: (any) -> () = Configuration.onViewportChanged
			
			if OnViewportChangedFunction ~= nil then
				OnViewportChangedFunction(ScrollFrame.AbsoluteWindowSize)
			end
		end
		
		local function synchronizeScrollOffset(ScrollFrame, Enabled)
			-- upvalues: Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), getViewportState (copy), CanvasOriginOffset (ref), GetCurrentFunction (copy), FFlagViewRecyclerReact084 (upval), ScrollOffset1 (ref), Count1 (ref), ScrollOffset (ref), ViewportLength (ref), AxisMapModule (upval), Configuration (ref), PublishViewportSize (ref), ViewRecyclerModule (upval), p1 (copy), v1 (ref), v2 (ref), setHostScrollOffset (copy), Flag (ref), Count3 (ref), HeartbeatConnection1 (ref), RunService (upval), Count2 (ref), settleCanvasOriginOffset (copy), notifyLogicalScrollOffset (copy), observeHostOffset (copy), getLogicalScrollOffset (copy)
			if Disconnected ~= ScrollHostLifecyclePhaseModule.Synchronized then return end
			local ViewportState = getViewportState(ScrollFrame)
			
			if ViewportState == nil then return end
			local LogicalScrollOffset: number = getLogicalScrollOffset(ViewportState)
			
			if FFlagViewRecyclerReact084 then
				ScrollOffset1 = ViewportState.scrollOffset
			end
			local IsCountMatch = Count1 == 0
			
			if IsCountMatch and ScrollOffset ~= nil then
				if math.abs(ViewportState.scrollOffset - ScrollOffset) < 0.5 then
					IsCountMatch = false
				else
					ScrollOffset = nil
				end
			end
			if FFlagViewRecyclerReact084 then
				local ViewportLength1 = ViewportLength
				
				if IsCountMatch and ViewportLength1 ~= nil and ViewportState.viewportLength ~= ViewportLength1 then
					local Largest = math.max(0, AxisMapModule.mainOf(ScrollFrame.AbsoluteCanvasSize, Configuration.axis) - ViewportState.viewportLength)
					local IsAbsoluteScrollOffsetBelow: boolean = ViewportLength1 < ViewportState.viewportLength and math.abs(ViewportState.scrollOffset - Largest) < 0.5
					local ScrollOffsetDelta = ViewportState.scrollOffset - CanvasOriginOffset
					PublishViewportSize(ViewportState)
					ViewportState = getViewportState(ScrollFrame) or ViewportState
					
					if IsAbsoluteScrollOffsetBelow then
						local LogicalScrollOffset1: number = getLogicalScrollOffset(ViewportState)
						observeHostOffset(ViewRecyclerModule.ScrollObservationKind.Programmatic, LogicalScrollOffset1)
						ScrollOffset = ViewportState.scrollOffset
						v1 = LogicalScrollOffset1
						
						if FFlagViewRecyclerReact084 then
							ScrollOffset1 = ViewportState.scrollOffset
							notifyLogicalScrollOffset(LogicalScrollOffset1)
						end
						IsCountMatch = false
					elseif ViewportState.scrollOffset ~= ScrollOffsetDelta + CanvasOriginOffset then
						Count1 += 1
						setHostScrollOffset(ScrollOffsetDelta + CanvasOriginOffset)
						Count1 -= 1
						ViewportState = getViewportState(ScrollFrame) or ViewportState
						ScrollOffset = ViewportState.scrollOffset
					end
					LogicalScrollOffset = getLogicalScrollOffset(ViewportState)
				end
			end
			if IsCountMatch and Enabled == true then
				Flag = true
				Count3 = 0
				
				if HeartbeatConnection1 == nil then
					HeartbeatConnection1 = RunService.Heartbeat:Connect(function()
						-- upvalues: Count3 (upval), Flag (upval), HeartbeatConnection1 (upval)
						Count3 += 1
						
						if Count3 >= 2 then
							stopRecentHostScroll()
						end
					end)
				end
			end
			if IsCountMatch and LogicalScrollOffset ~= v1 then
				observeHostOffset(ViewRecyclerModule.ScrollObservationKind.User, LogicalScrollOffset)
				v1 = LogicalScrollOffset
			end
			if IsCountMatch and CanvasOriginOffset ~= 0 then
				Count2 = 0
				
				if ViewportState.scrollOffset <= 0.5 then
					settleCanvasOriginOffset(nil)
				end
			end
			notifyLogicalScrollOffset(LogicalScrollOffset)
		end
		
		local function isPointerInput(Input): boolean --[[ Line: 566 | Recovered 2 calls inlined by the compiler ]]
			return Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1
		end
		
		local function connectHost(ScrollFrame1)
			-- upvalues: ScrollFrame (ref), disconnectHost (copy), FFlagViewRecyclerReact084 (upval), CanvasSize (ref), FFlagViewRecyclerReact08 (upval), List (copy), Configuration (ref), p1 (copy), publishCanvas (copy), synchronizeViewport (copy), synchronizeScrollOffset (copy), RunService (upval), Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), AxisMapModule (upval), ScrollOffset1 (ref), Tbl (copy), Callback (ref), UserInputService (upval), isPointerInput (copy)
			if ScrollFrame == ScrollFrame1 then return end
			disconnectHost()
			ScrollFrame = ScrollFrame1
			
			if ScrollFrame1 == nil or typeof(ScrollFrame1) ~= "Instance" then return end
			if FFlagViewRecyclerReact084 then
				CanvasSize = ScrollFrame1.CanvasSize
			elseif FFlagViewRecyclerReact08 then
				CanvasSize = ScrollFrame1.CanvasSize
			end
			table.insert(List, ScrollFrame1:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
				-- upvalues: Configuration (upval), p1 (upval), publishCanvas (upval), synchronizeViewport (upval), ScrollFrame1 (copy)
				Configuration = p1.getConfiguration()
				publishCanvas()
				synchronizeViewport(ScrollFrame1)
			end))
			table.insert(List, ScrollFrame1:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				-- upvalues: Configuration (upval), p1 (upval), synchronizeScrollOffset (upval), ScrollFrame1 (copy)
				Configuration = p1.getConfiguration()
				synchronizeScrollOffset(ScrollFrame1, true)
			end))
			table.insert(List, (if FFlagViewRecyclerReact084 then RunService.RenderStepped else ScrollFrame1.InputBegan):Connect(if FFlagViewRecyclerReact084 then function()
				-- upvalues: Disconnected (upval), ScrollHostLifecyclePhaseModule (upval), AxisMapModule (upval), ScrollFrame1 (copy), Configuration (upval), ScrollOffset1 (upval), p1 (upval), synchronizeScrollOffset (upval)
				if Disconnected == ScrollHostLifecyclePhaseModule.Synchronized and AxisMapModule.mainOf(ScrollFrame1.CanvasPosition, Configuration.axis) ~= ScrollOffset1 then
					Configuration = p1.getConfiguration()
					synchronizeScrollOffset(ScrollFrame1, true)
				end
			end else function(Input)
				-- upvalues: Tbl (upval), isPointerInput (upval)
				if isPointerInput(Input) then
					Tbl[Input] = true
				end
			end))
			
			if FFlagViewRecyclerReact084 then
				table.insert(List, ScrollFrame1.InputBegan:Connect(function(Input)
					-- upvalues: Tbl (upval), Callback (upval), isPointerInput (upval)
					if isPointerInput(Input) then
						Tbl[Input] = true
						Callback()
					end
				end))
				table.insert(List, ScrollFrame1.InputChanged:Connect(function(Input)
					-- upvalues: Callback (upval)
					if Input.UserInputType == Enum.UserInputType.MouseWheel then
						Callback()
					end
				end))
			end
			table.insert(List, ScrollFrame1.InputEnded:Connect(function(Input)
				-- upvalues: Tbl (upval)
				Tbl[Input] = nil
			end))
			table.insert(List, UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: Tbl (upval)
				Tbl[Input] = nil
			end))
		end
		
		return {
			connect = function()
				-- upvalues: Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), Count (ref), Configuration (ref), p1 (copy), Axis (ref), connectHost (copy), publishCanvas (copy), synchronizeViewport (copy), synchronizeScrollOffset (copy), disconnectHost (copy)
				assert(Disconnected == ScrollHostLifecyclePhaseModule.Disconnected, "ScrollHost: already connected")
				Count += 1
				local Count1: number = Count
				Configuration = p1.getConfiguration()
				Axis = Configuration.axis
				Disconnected = ScrollHostLifecyclePhaseModule.Priming
				connectHost(p1.getInstance())
				local Success, Result = pcall(function()
					-- upvalues: Disconnected (upval), ScrollHostLifecyclePhaseModule (upval), publishCanvas (upval), p1 (upval), synchronizeViewport (upval), synchronizeScrollOffset (upval)
					Disconnected = ScrollHostLifecyclePhaseModule.Synchronized
					publishCanvas()
					local _Instance = p1.getInstance()
					
					if _Instance ~= nil then
						synchronizeViewport(_Instance)
						synchronizeScrollOffset(_Instance)
					end
				end)
				
				if not Success then
					Disconnected = ScrollHostLifecyclePhaseModule.Disconnected
					disconnectHost()
					error(Result, 0)
				end
				local Flag = false
				
				return function()
					-- upvalues: Flag (ref), Disconnected (upval), ScrollHostLifecyclePhaseModule (upval), Count (upval), Count1 (copy), disconnectHost (upval)
					if Flag then return end
					Flag = true
					
					if Disconnected ~= ScrollHostLifecyclePhaseModule.Disconnected and Count == Count1 then
						Disconnected = ScrollHostLifecyclePhaseModule.Disconnected
						disconnectHost()
					end
				end
			end,
			scrollingFrameChanged = function()
				-- upvalues: Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), Configuration (ref), p1 (copy), connectHost (copy), publishCanvas (copy), synchronizeViewport (copy), synchronizeScrollOffset (copy)
				if Disconnected == ScrollHostLifecyclePhaseModule.Disconnected then return end
				Configuration = p1.getConfiguration()
				local _Instance = p1.getInstance()
				connectHost(_Instance)
				
				if _Instance ~= nil then
					publishCanvas()
					synchronizeViewport(_Instance)
					synchronizeScrollOffset(_Instance)
				end
			end,
			configurationChanged = function()
				-- upvalues: Configuration (ref), p1 (copy), Axis (ref), Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), publishCanvas (copy), synchronizeViewport (copy), synchronizeScrollOffset (copy)
				Configuration = p1.getConfiguration()
				local Configuration1 = Configuration
				local IsNotAxisMatch = Configuration1.axis ~= Axis
				Axis = Configuration1.axis
				
				if Disconnected ~= ScrollHostLifecyclePhaseModule.Disconnected and IsNotAxisMatch then
					local _Instance = p1.getInstance()
					
					if _Instance ~= nil then
						publishCanvas()
						synchronizeViewport(_Instance)
						synchronizeScrollOffset(_Instance)
					end
				end
			end,
			applyRecord = function(p2, Callback: () -> ())
				-- upvalues: FFlagViewRecyclerReact084 (upval), Callback1 (ref), Disconnected (ref), ScrollHostLifecyclePhaseModule (upval), Configuration (ref), p1 (copy), CanvasOriginOffset (ref), Tbl (copy), AxisMapModule (upval), Flag (ref), publishCanvas (copy), Count2 (ref), HeartbeatConnection (ref), RunService (upval), settleCanvasOriginOffset (copy), v1 (ref), v2 (ref), applyProgrammaticScrollOffset (copy), notifyLogicalScrollOffset (copy), isHostScrolling (copy), isAtLeadingScrollBoundary (copy)
				if FFlagViewRecyclerReact084 then
					Callback1(p2)
				end
				if Disconnected == ScrollHostLifecyclePhaseModule.Disconnected then
					Callback()
					
					return
				end
				Configuration = p1.getConfiguration()
				local ScrollCorrection = p2.scrollCorrection
				local ScrollOffset = if p2.scrollPositionChanged then p2.scrollState.scrollOffset else nil
				local Flag1 = false
				local v4 = nil
				
				if ScrollCorrection == 0 then
					v4 = false
					
					if CanvasOriginOffset ~= 0 then
						Flag1 = true
					end
				else
					Flag1 = true
				end
				if Flag1 then
					v4 = isHostScrolling()
				end
				local ScrollPositionFollowsCorrection = false
				
				if ScrollCorrection ~= 0 then
					ScrollPositionFollowsCorrection = p2.scrollPositionFollowsCorrection
					
					if ScrollPositionFollowsCorrection then
						ScrollPositionFollowsCorrection = v4
						
						if ScrollPositionFollowsCorrection then
							ScrollPositionFollowsCorrection = not isAtLeadingScrollBoundary()
						end
					end
				end
				if ScrollPositionFollowsCorrection then
					local CanvasOriginOffsetDelta = CanvasOriginOffset - ScrollCorrection
					
					if CanvasOriginOffset ~= CanvasOriginOffsetDelta then
						CanvasOriginOffset = CanvasOriginOffsetDelta
						
						if p1.onCanvasOriginMoved == nil then
						end
					end
					Callback()
					
					if p1.onCanvasOriginMoved ~= nil then
						p1.onCanvasOriginMoved()
					end
					publishCanvas()
					Count2 = 0
					
					if HeartbeatConnection == nil and CanvasOriginOffset ~= 0 then
						HeartbeatConnection = RunService.Heartbeat:Connect(function()
							-- upvalues: Tbl (upval), p1 (upval), AxisMapModule (upval), Configuration (upval), Flag (upval), Count2 (upval), settleCanvasOriginOffset (upval)
							local v5 = isHostScrolling()
							if v5 then
								Count2 = 0
								
								return
							end
							Count2 += 1
							
							if Count2 >= 2 then
								settleCanvasOriginOffset(nil)
							end
						end)
					end
					if ScrollOffset ~= nil then
						v1 = ScrollOffset
						notifyLogicalScrollOffset(ScrollOffset)
					end
				else
					Callback()
					
					if CanvasOriginOffset == 0 or ScrollOffset == nil and v4 then
						if p2.scrollPositionChanged or p2.contentLengthChanged then
							publishCanvas()
						end
						if ScrollOffset ~= nil then
							applyProgrammaticScrollOffset(ScrollOffset)
						end
					else
						settleCanvasOriginOffset(ScrollOffset)
					end
				end
				if p2.contentLengthChanged then
					local OnContentLengthChangedFunction: (any) -> () = Configuration.onContentLengthChanged
					
					if OnContentLengthChangedFunction ~= nil then
						OnContentLengthChangedFunction(p2.contentLength)
					end
				end
				if p2.startReached and Configuration.onStartReached ~= nil then
					Configuration.onStartReached()
				end
				if p2.endReached and Configuration.onEndReached ~= nil then
					Configuration.onEndReached()
				end
			end,
			getCanvasOriginOffset = function()
				-- upvalues: CanvasOriginOffset (ref)
				return CanvasOriginOffset
			end,
			isReady = function(): boolean
				-- upvalues: Configuration (ref), p1 (copy), getViewportState (copy)
				Configuration = p1.getConfiguration()
				
				return getViewportState(nil) ~= nil
			end
		}
	end
}