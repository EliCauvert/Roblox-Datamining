local RunService = game:GetService("RunService")
local ClassifyJumpModule = require(script.Parent.classifyJump)

local function findRowItem(p1, Parent)
	local v1 = p1
	while true do
		local Parent1 = v1.Parent
		if Parent1 == nil or (Parent1 == Parent or not Parent1:IsA("GuiObject")) then
			return v1
		elseif Parent1:FindFirstChildWhichIsA("UIListLayout") == nil then
			v1 = Parent1
		else
			return v1
		end
	end
end

local function findFallbackContainer(p2)
	local Object = p2
	local Gui1 = nil
	while true do
		Gui1 = nil
		for _, Gui in Object:GetChildren() do
			if Gui:IsA("GuiObject") and Gui:FindFirstChildWhichIsA("UIListLayout") ~= nil then
				Gui1 = Gui
				break
			end
		end
		if Gui1 == nil then
			break
		end
		Object = Gui1
	end
	return Object
end

return function(p3)
	-- upvalues: findRowItem (copy), findFallbackContainer (copy), ClassifyJumpModule (copy), RunService (copy)
	local PrintFunction = p3.print
	local Now = p3.now or os.clock
	local Enabled = false
	local t = {}
	local v2 = nil
	local List = {}
	local HeartbeatConnection = nil
	local Count = 0
	
	local function _(Key)
		-- upvalues: t (copy)
		local Entry = t[Key]
		
		if Entry == nil then
			Entry = {
				scroll = nil,
				rowFrame = nil,
				phase = "hidden",
				tweenEnd = 0
			}
			t[Key] = Entry
		end
		return Entry
	end
	
	local _ = function(p4)
		local Scroll = p4.scroll
		
		return if Scroll == nil or not Scroll:IsDescendantOf(game) then nil else Scroll
	end
	
	local _ = function(p4)
		local RowFrame = p4.rowFrame
		
		return if RowFrame == nil or RowFrame.Parent == nil then nil else RowFrame
	end
	
	local _ = function(p4)
		local RowFrame = p4.rowFrame
		local RowFrame1 = if RowFrame == nil or RowFrame.Parent == nil then nil else RowFrame
		
		return if RowFrame1 then RowFrame1.AbsoluteSize.Y else 0
	end
	
	local function getRows(Surface, ScrollFrame)
		-- upvalues: findRowItem (upval), findFallbackContainer (upval)
		local RowFrame = Surface.rowFrame
		local RowFrame1 = if RowFrame == nil or RowFrame.Parent == nil then nil else RowFrame
		local Gui = nil
		local Parent = nil
		
		if RowFrame1 == nil then
			Parent = findFallbackContainer(ScrollFrame)
		else
			Gui = findRowItem(RowFrame1, ScrollFrame)
			Parent = Gui.Parent or ScrollFrame
		end
		local Guis = {}
		
		for _, Gui1 in Parent:GetChildren() do
			if Gui1:IsA("GuiObject") and Gui1 ~= Gui then
				table.insert(Guis, Gui1)
			end
		end
		return Guis, Gui
	end
	
	local function pickTracked(Frames, Frame)
		local Y: number = Frame.AbsolutePosition.Y
		local NewY = Y + Frame.AbsoluteWindowSize.Y
		local v3 = nil
		local v4 = -1e999
		
		for _, frame in Frames do
			local Y1 = frame.AbsolutePosition.Y
			local NewY1 = Y1 + frame.AbsoluteSize.Y
			
			if frame.Visible and frame.AbsoluteSize.Y > 0 and Y - 0.5 <= Y1 and NewY1 <= NewY + 0.5 and v4 < Y1 then
				v3 = frame
				v4 = Y1
			end
		end
		return v3
	end
	
	local function sample(p4, p5)
		-- upvalues: PrintFunction (copy), getRows (copy), pickTracked (copy), ClassifyJumpModule (upval), Now (copy)
		local Surface = p4.surface
		local Scroll = Surface.scroll
		local Scroll1 = if Scroll == nil or not Scroll:IsDescendantOf(game) then nil else Scroll
		local RowFrame = Surface.rowFrame
		local RowFrame1 = if RowFrame == nil or RowFrame.Parent == nil then nil else RowFrame
		local Y = if RowFrame1 then RowFrame1.AbsoluteSize.Y else 0
		local Frame = p4.frame
		local Message: string = `[ExpChatTypingTrace] event={p4.id} type={p4.label} frame={Frame} dt={string.format("%.4f", p5)}`
		local RowHeightName: string = `rowHeight={string.format("%.1f", Y)} rowPhase={Surface.phase}`
		
		if Scroll1 == nil then
			PrintFunction(`{Message} canvasY=n/a posY=n/a windowY=n/a locked=n/a {RowHeightName} newMsgH=n/a`)
			
			return
		end
		local Y1 = Scroll1.AbsoluteCanvasSize.Y
		local Y11 = Scroll1.CanvasPosition.Y
		local Y2 = Scroll1.AbsoluteWindowSize.Y
		local IsMagnitudeBelow = math.abs(Y1 - (Y11 + Y2)) <= 2
		local Rows = getRows(Surface, Scroll1)
		
		if p4.kind == "message_insert" and p4.newRow == nil then
			local v5 = -1e999
			
			for _, row in Rows do
				local Y3 = row.AbsolutePosition.Y
				
				if not p4.known[row] and v5 < Y3 then
					p4.newRow = row
					v5 = Y3
				end
			end
		end
		local NewRow = p4.newRow
		
		if NewRow ~= nil and NewRow.Parent == nil then
			NewRow = nil
			p4.newRow = nil
		end
		local Y4 = if NewRow then NewRow.AbsoluteSize.Y else nil
		local Tracked = p4.tracked
		
		if Tracked == nil or Tracked.Parent == nil or not Tracked.Visible then
			local PickTrackedResult = pickTracked(Rows, Scroll1)
			p4.tracked = PickTrackedResult
			p4.trackedY = if PickTrackedResult then PickTrackedResult.AbsolutePosition.Y else 0
		else
			local Y5 = Tracked.AbsolutePosition.Y
			local PreviousCanvas = p4.previousCanvas
			local PreviousPosition = p4.previousPosition
			local ClassifyResult = ClassifyJumpModule.classify({
				dy = Y5 - p4.trackedY,
				tweenRunning = Now() < Surface.tweenEnd,
				eventKind = p4.kind,
				swapHappened = p4.swapHappened,
				messageHeight = Y4,
				rowHeight = p4.rowHeightAtEvent,
				canvasGrewRecently = PreviousCanvas ~= nil and Y1 - PreviousCanvas > 0.5 or p4.canvasGrewLastFrame,
				canvasPositionMoved = PreviousPosition ~= nil and math.abs(Y11 - PreviousPosition) > 0.5,
				newRowPreviousHeight = p4.newRowPreviousHeight,
				newRowHeight = Y4
			})
			
			if ClassifyResult.isJump then
				PrintFunction(`[ExpChatTypingTrace] JUMP event={p4.id} frame={Frame} dy={string.format("%.1f", Y5 - p4.trackedY)} cause_hint={ClassifyResult.causeHint}`)
			end
			p4.trackedY = Y5
		end
		p4.canvasGrewLastFrame = p4.previousCanvas ~= nil and Y1 - p4.previousCanvas > 0.5
		p4.previousCanvas = Y1
		p4.previousPosition = Y11
		p4.newRowPreviousHeight = Y4
		PrintFunction(`{Message} canvasY={string.format("%.1f", Y1)} posY={string.format("%.1f", Y11)} windowY={string.format("%.1f", Y2)} locked={tostring(IsMagnitudeBelow)} {RowHeightName} newMsgH={if Y4 then string.format("%.1f", Y4) else "n/a"}`)
	end
	
	local _ = function()
		-- upvalues: List (copy), HeartbeatConnection (ref)
		if #List == 0 and HeartbeatConnection ~= nil then
			HeartbeatConnection:Disconnect()
			HeartbeatConnection = nil
		end
	end
	
	local function onHeartbeat(DeltaTime)
		-- upvalues: List (copy), sample (copy), HeartbeatConnection (ref)
		for i = #List, 1, -1 do
			local Entry = List[i]
			Entry.frame += 1
			sample(Entry, DeltaTime)
			
			if Entry.frame >= 60 then
				table.remove(List, i)
			end
		end
		if #List == 0 and HeartbeatConnection ~= nil then
			HeartbeatConnection:Disconnect()
			HeartbeatConnection = nil
		end
	end
	
	local function openWindow(Kind, Label, Surface)
		-- upvalues: List (copy), Count (ref), getRows (copy), sample (copy), HeartbeatConnection (ref), RunService (upval), onHeartbeat (copy)
		if #List >= 8 then return end
		Count += 1
		local Scroll = Surface.scroll
		local Scroll1 = if Scroll == nil or not Scroll:IsDescendantOf(game) then nil else Scroll
		local Known = {}
		
		if Scroll1 ~= nil then
			for _, value in getRows(Surface, Scroll1) do
				Known[value] = true
			end
		end
		local RowFrame = Surface.rowFrame
		local RowFrame1 = if RowFrame == nil or RowFrame.Parent == nil then nil else RowFrame
		local config = {
			frame = 0,
			tracked = nil,
			trackedY = 0,
			newRow = nil,
			newRowPreviousHeight = nil,
			previousCanvas = nil,
			previousPosition = nil,
			canvasGrewLastFrame = false,
			id = Count,
			label = Label,
			kind = Kind,
			surface = Surface,
			known = Known,
			swapHappened = Kind == "message_insert" and Surface.phase ~= "hidden",
			rowHeightAtEvent = if RowFrame1 then RowFrame1.AbsoluteSize.Y else 0
		}
		table.insert(List, config)
		sample(config, 0)
		
		if HeartbeatConnection == nil then
			HeartbeatConnection = RunService.Heartbeat:Connect(onHeartbeat)
		end
	end
	
	return {
		isEnabled = function()
			-- upvalues: Enabled (ref)
			return Enabled
		end,
		setEnabled = function(Value)
			-- upvalues: Enabled (ref), List (copy), HeartbeatConnection (ref)
			Enabled = Value
			
			if not Value then
				table.clear(List)
				
				if #List == 0 and HeartbeatConnection ~= nil then
					HeartbeatConnection:Disconnect()
					HeartbeatConnection = nil
				end
			end
		end,
		registerScroll = function(Key, Scroll)
			-- upvalues: t (copy), v2 (ref)
			local Entry = t[Key]
			
			if Entry == nil then
				Entry = {
					scroll = nil,
					rowFrame = nil,
					phase = "hidden",
					tweenEnd = 0
				}
				t[Key] = Entry
			end
			Entry.scroll = Scroll
			v2 = Entry
		end,
		traceRowPhase = function(Key, Phase, RowFrame, p6)
			-- upvalues: t (copy), v2 (ref), Enabled (ref), Now (copy), openWindow (copy)
			local Entry = t[Key]
			
			if Entry == nil then
				Entry = {
					scroll = nil,
					rowFrame = nil,
					phase = "hidden",
					tweenEnd = 0
				}
				t[Key] = Entry
			end
			if RowFrame ~= nil then
				Entry.rowFrame = RowFrame
				Entry.scroll = RowFrame:FindFirstAncestorWhichIsA("ScrollingFrame") or Entry.scroll
				v2 = Entry
			end
			Entry.phase = Phase
			
			if Enabled then
				Entry.tweenEnd = if p6 and Phase ~= "hidden" then Now() + p6 else 0
				openWindow("row_phase", `row_{Phase}`, Entry)
				
				return
			end
		end,
		traceMessageInsert = function(p6)
			-- upvalues: Enabled (ref), t (copy), v2 (ref), Count (ref), PrintFunction (copy), openWindow (copy)
			if not Enabled then return end
			local Entry = t[p6] or v2
			
			if Entry == nil then
				Count += 1
				PrintFunction(`[ExpChatTypingTrace] event={Count} type=message_insert no_surface=true`)
				
				return
			else
				openWindow("message_insert", "message_insert", Entry)
			end
		end
	}
end