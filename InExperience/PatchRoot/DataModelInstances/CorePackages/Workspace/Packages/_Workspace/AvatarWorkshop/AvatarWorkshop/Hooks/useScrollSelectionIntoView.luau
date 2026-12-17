local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

local function _(p1)
	if p1 then
		local NativeScrollRef = p1:getNativeScrollRef()
		local Current = if NativeScrollRef and NativeScrollRef._nativeRef then NativeScrollRef._nativeRef.current else nil
		
		return if Current and typeof(Current) == "Instance" and Current:IsA("ScrollingFrame") then Current else nil
	else
		return nil
	end
end

local function getTargetOffset(ScrollFrame, Frame: Frame, Current)
	local Y = ScrollFrame.AbsolutePosition.Y
	local NewY = Y + Current + 4
	local YDelta = Y + ScrollFrame.AbsoluteWindowSize.Y - 4
	local Y1: number = Frame.AbsolutePosition.Y
	local NewY1 = Y1 + Frame.AbsoluteSize.Y
	local v1 = 0
	
	if YDelta - NewY < NewY1 - Y1 then
		v1 = Y1 - NewY
	elseif Y1 < NewY then
		v1 = Y1 - NewY
	elseif YDelta < NewY1 then
		v1 = NewY1 - YDelta
	end
	if v1 == 0 then
		return nil
	else
		local Y2: number = ScrollFrame.CanvasPosition.Y
		local ClampedValue = math.clamp(Y2 + v1, 0, (math.max(0, ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y)))
		
		return if math.abs(ClampedValue - Y2) < 0.5 then nil else ClampedValue
	end
end

return function(p1, Current)
	-- upvalues: ReactModule (copy), GuiService (copy), getTargetOffset (copy), RunService (copy)
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), GuiService (upval), getTargetOffset (upval), UseRefResult (copy), RunService (upval)
		local HeartbeatConnection = nil
		local Count = 0
		local _ = nil
		
		local function _()
			-- upvalues: HeartbeatConnection (ref)
			if HeartbeatConnection then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
			end
		end
		
		local function scrollIntoView(): boolean
			-- upvalues: p1 (upval), GuiService (upval), getTargetOffset (upval), UseRefResult (upval)
			local Current = p1.current
			local ScrollFrame = nil
			
			if Current then
				local NativeScrollRef = Current:getNativeScrollRef()
				local Current1 = if NativeScrollRef and NativeScrollRef._nativeRef then NativeScrollRef._nativeRef.current else nil
				ScrollFrame = if Current1 and typeof(Current1) == "Instance" and Current1:IsA("ScrollingFrame") then Current1 else nil
			else
				ScrollFrame = nil
			end
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if not Current or not ScrollFrame or not SelectedCoreObject or not SelectedCoreObject:IsDescendantOf(ScrollFrame) then
				return false
			end
			local TargetOffset = getTargetOffset(ScrollFrame, SelectedCoreObject, UseRefResult.current)
			
			if TargetOffset then
				Current:scrollToOffset({ animated = false, offset = TargetOffset })
			end
			return TargetOffset ~= nil
		end
		
		local function scheduleScroll()
			-- upvalues: HeartbeatConnection (ref), RunService (upval), scrollIntoView (copy), Count (ref), scheduleScroll (ref)
			if HeartbeatConnection then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
			end
			HeartbeatConnection = RunService.Heartbeat:Once(function()
				-- upvalues: HeartbeatConnection (upval), scrollIntoView (upval), Count (upval), scheduleScroll (upval)
				HeartbeatConnection = nil
				
				if scrollIntoView() then
					Count = 4
				end
				if Count > 0 then
					Count -= 1
					scheduleScroll()
				end
			end)
		end
		
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(function()
			-- upvalues: p1 (upval), GuiService (upval), HeartbeatConnection (ref), Count (ref), scheduleScroll (ref)
			local Current = p1.current
			local Ancestor = nil
			
			if Current then
				local NativeScrollRef = Current:getNativeScrollRef()
				local Current1 = if NativeScrollRef and NativeScrollRef._nativeRef then NativeScrollRef._nativeRef.current else nil
				Ancestor = if Current1 and typeof(Current1) == "Instance" and Current1:IsA("ScrollingFrame") then Current1 else nil
			else
				Ancestor = nil
			end
			local SelectedCoreObject = GuiService.SelectedCoreObject
			
			if Ancestor and SelectedCoreObject and SelectedCoreObject:IsDescendantOf(Ancestor) then
				Count = 4
				scheduleScroll()
				
				return
			end
			if HeartbeatConnection then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
			end
		end)
		
		return function()
			-- upvalues: Connection (copy), HeartbeatConnection (ref)
			Connection:Disconnect()
			
			if HeartbeatConnection then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
			end
		end
	end, { p1 })
end