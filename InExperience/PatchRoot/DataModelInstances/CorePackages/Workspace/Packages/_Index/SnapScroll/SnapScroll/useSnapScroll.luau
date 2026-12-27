local SnapScroll = script:FindFirstAncestor("SnapScroll")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(SnapScroll.Parent.React)
local SnapMathModule = require(SnapScroll.snapMath)
local FFlagSnapScrollInputImprovementsModule = require(SnapScroll.Flags.FFlagSnapScrollInputImprovements)
local FFlagSnapScrollOnSnapStartModule = require(SnapScroll.Flags.FFlagSnapScrollOnSnapStart)
local FFlagSnapScrollInputModeSwitchFixModule = require(SnapScroll.Flags.FFlagSnapScrollInputModeSwitchFix)
local FFlagSnapScrollFocusNavInputModule = require(SnapScroll.Flags.FFlagSnapScrollFocusNavInput)

local function isShown(ScrollingFrame)
	local Parent = ScrollingFrame
	while Parent do
		if Parent:IsA("GuiObject") then
			if not Parent.Visible then
				return false
			end
		elseif Parent:IsA("LayerCollector") then
			return Parent.Enabled
		end
		Parent = Parent.Parent
	end
	return false
end

local function _(Frame: Frame, Vector): boolean
	-- upvalues: isShown (copy)
	if isShown(Frame) then
		local AbsolutePosition = Frame.AbsolutePosition
		local AbsoluteSize = Frame.AbsoluteSize
		
		return AbsolutePosition.X <= Vector.X and (Vector.X <= AbsolutePosition.X + AbsoluteSize.X and AbsolutePosition.Y <= Vector.Y) and Vector.Y <= AbsolutePosition.Y + AbsoluteSize.Y
	else
		return false
	end
end

return function(Current)
	-- upvalues: FFlagSnapScrollInputModeSwitchFixModule (copy), ReactModule (copy), FFlagSnapScrollInputImprovementsModule (copy), SnapMathModule (copy), FFlagSnapScrollOnSnapStartModule (copy), RunService (copy), UserInputService (copy), isShown (copy), FFlagSnapScrollFocusNavInputModule (copy)
	local ScrollingFrame = Current.scrollingFrame
	local Count = Current.count
	local DistanceBetweenItemStarts = Current.distanceBetweenItemStarts
	local NativeScrollEnabled = Current.nativeScrollEnabled
	local IsNativeScrollFollowsTouch: boolean = FFlagSnapScrollInputModeSwitchFixModule and Current.nativeScrollFollowsTouch == true
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseRefResult1 = ReactModule.useRef(1)
	local UseRefResult2 = ReactModule.useRef(1)
	local UseRefResult3 = ReactModule.useRef(true)
	local UseRefResult4 = ReactModule.useRef(false)
	local UseRefResult5 = ReactModule.useRef(0)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseRefResult7 = ReactModule.useRef(nil)
	local UseRefResult8 = ReactModule.useRef(0)
	local UseRefResult9 = ReactModule.useRef(0)
	local UseRefResult10 = ReactModule.useRef(nil)
	local UseRefResult11 = ReactModule.useRef({})
	local UseRefResult12 = ReactModule.useRef(false)
	local UseRefResult13 = ReactModule.useRef(0)
	local UseRefResult14 = if FFlagSnapScrollInputImprovementsModule then ReactModule.useRef({
		interruptedTarget = nil,
		interruptedFromGesture = false,
		springFromGesture = false
	}) else nil
	local UseRefResult15 = ReactModule.useRef(0)
	local UseRefResult16 = ReactModule.useRef(-1e999)
	local UseResult = ReactModule.useCallback(function(ScrollFrame, Y)
		-- upvalues: UseRefResult10 (copy)
		UseRefResult10.current = Y
		ScrollFrame.CanvasPosition = Vector2.new(ScrollFrame.CanvasPosition.X, Y)
	end, {})
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult2 (copy), UseRefResult (copy)
		if Current ~= UseRefResult2.current then
			UseRefResult2.current = Current
			local OnActiveIndexChangedFunction: (any) -> () = UseRefResult.current.onActiveIndexChanged
			
			if OnActiveIndexChangedFunction then
				OnActiveIndexChangedFunction(Current)
			end
		end
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult7 (copy)
		if UseRefResult7.current then
			UseRefResult7.current:Disconnect()
			UseRefResult7.current = nil
		end
	end, {})
	local UseResult3 = ReactModule.useCallback(function(p1, Current, p2)
		-- upvalues: ScrollingFrame (copy), UseRefResult (copy), UseResult2 (copy), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (copy), UseRefResult15 (copy), SnapMathModule (upval), UseRefResult1 (copy), FFlagSnapScrollOnSnapStartModule (upval), UseResult1 (copy), UseResult (copy), UseRefResult8 (copy), UseRefResult9 (copy), UseRefResult7 (copy), RunService (upval), UseRefResult3 (copy), UseRefResult12 (copy)
		local Current1 = UseRefResult.current
		UseResult2()
		
		if FFlagSnapScrollInputImprovementsModule and UseRefResult14 then
			UseRefResult14.current.springFromGesture = false
		end
		UseRefResult15.current += 1
		
		if Current1.count < 1 then return end
		local ClampIndexResult = SnapMathModule.clampIndex(p1, Current1.count)
		UseRefResult1.current = ClampIndexResult
		
		if FFlagSnapScrollOnSnapStartModule and Current1.onSnapStart then
			Current1.onSnapStart(ClampIndexResult)
		end
		if not ScrollingFrame or Current1.distanceBetweenItemStarts <= 0 then
			UseResult1(ClampIndexResult)
			
			return
		end
		local OffsetForIndexResult = SnapMathModule.offsetForIndex(ClampIndexResult, Current1.distanceBetweenItemStarts)
		
		if p2 or Current1.animated == false then
			ScrollingFrame:ResetScrollVelocity()
			UseResult(ScrollingFrame, OffsetForIndexResult)
			UseResult1(ClampIndexResult)
			
			return
		else
			UseRefResult8.current = ScrollingFrame.CanvasPosition.Y
			UseRefResult9.current = Current
			ScrollingFrame:ResetScrollVelocity()
			UseRefResult7.current = RunService.Heartbeat:Connect(function(DeltaTime: number)
				-- upvalues: UseRefResult3 (upval), UseRefResult12 (upval), UseResult2 (upval), ScrollingFrame (copy), UseRefResult (upval), SnapMathModule (upval), UseRefResult8 (upval), UseRefResult9 (upval), OffsetForIndexResult (copy), UseResult (upval), UseResult1 (upval), ClampIndexResult (copy)
				if not UseRefResult3.current or UseRefResult12.current then
					UseResult2()
					
					return
				end
				ScrollingFrame:ResetScrollVelocity()
				local StepSpringResult, StepSpringResult2 = SnapMathModule.stepSpring(UseRefResult8.current, UseRefResult9.current, OffsetForIndexResult, math.min(DeltaTime, 0.03333333333333333), UseRefResult.current.springFrequency or 3)
				UseRefResult8.current = StepSpringResult
				UseRefResult9.current = StepSpringResult2
				
				if SnapMathModule.isSettled(StepSpringResult, StepSpringResult2, OffsetForIndexResult) then
					UseResult2()
					UseResult(ScrollingFrame, OffsetForIndexResult)
					UseResult1(ClampIndexResult)
					
					return
				else
					UseResult(ScrollingFrame, StepSpringResult)
				end
			end)
		end
	end, { ScrollingFrame, UseResult2, UseResult, UseResult1 })
	local UseResult4 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseResult3 (copy)
		UseResult3(p1, 0, p2)
	end, { UseResult3 })
	local UseResult5 = ReactModule.useCallback(function(p1, p2, p3, p4, p5)
		-- upvalues: UseRefResult (copy), SnapMathModule (upval), UseResult3 (copy)
		local Current = UseRefResult.current
		
		if Current.distanceBetweenItemStarts > 0 then
			UseResult3(SnapMathModule.resolveReleaseIndex(p1, p2, p3, Current.distanceBetweenItemStarts, Current.count, Current.releaseConfig, p4, p5), p3)
			
			return
		end
	end, { UseResult3 })
	ReactModule.useLayoutEffect(function()
		-- upvalues: ScrollingFrame (copy), UseRefResult6 (copy), UseResult2 (copy), Count (copy), DistanceBetweenItemStarts (copy), UseRefResult4 (copy), UseRefResult5 (copy), SnapMathModule (upval), UseRefResult (copy), UseRefResult2 (copy), UseResult3 (copy), UseRefResult1 (copy), UseRefResult7 (copy), UseRefResult12 (copy)
		local IsNotScrollingFrameMatch = ScrollingFrame ~= UseRefResult6.current
		
		if IsNotScrollingFrameMatch then
			UseResult2()
		end
		if Count < 1 then
			UseResult2()
			
			return
		end
		if not ScrollingFrame or DistanceBetweenItemStarts <= 0 then return end
		if not UseRefResult4.current then
			UseRefResult4.current = true
			UseRefResult5.current = DistanceBetweenItemStarts
			UseRefResult6.current = ScrollingFrame
			local ClampIndexResult = SnapMathModule.clampIndex(UseRefResult.current.initialIndex or 1, Count)
			UseRefResult2.current = ClampIndexResult
			UseResult3(ClampIndexResult, 0, true)
			
			return
		end
		local IsNotDistanceBetweenItemStartsMatch = DistanceBetweenItemStarts ~= UseRefResult5.current
		UseRefResult5.current = DistanceBetweenItemStarts
		UseRefResult6.current = ScrollingFrame
		local ClampIndexResult = SnapMathModule.clampIndex(UseRefResult1.current, Count)
		local IsClampIndexResultMatch: boolean = UseRefResult7.current ~= nil and ClampIndexResult == UseRefResult1.current
		
		if (not UseRefResult12.current or IsNotScrollingFrameMatch) and (not IsClampIndexResultMatch or IsNotDistanceBetweenItemStartsMatch) then
			UseResult3(ClampIndexResult, 0, true)
			
			return
		end
	end, {
		ScrollingFrame,
		DistanceBetweenItemStarts,
		Count,
		UseResult3,
		UseResult2
	})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), UseRefResult15 (copy), UseResult2 (copy)
		UseRefResult3.current = true
		
		return function()
			-- upvalues: UseRefResult3 (upval), UseRefResult15 (upval), UseResult2 (upval)
			UseRefResult3.current = false
			UseRefResult15.current += 1
			UseResult2()
		end
	end, { UseResult2 })
	
	if not FFlagSnapScrollInputModeSwitchFixModule then
		ReactModule.useEffect(function()
			-- upvalues: ScrollingFrame (copy), NativeScrollEnabled (copy), UseRefResult11 (copy), UserInputService (upval), isShown (upval), UseRefResult12 (copy), UseRefResult13 (copy), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (copy), UseRefResult7 (copy), UseRefResult1 (copy), UseResult2 (copy), UseResult5 (copy)
			if not ScrollingFrame or not NativeScrollEnabled then return end
			UseRefResult11.current = {}
			local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
				-- upvalues: ScrollingFrame (copy), isShown (upval), UseRefResult11 (upval), UseRefResult12 (upval), UseRefResult13 (upval), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (upval), UseRefResult7 (upval), UseRefResult1 (upval), UseResult2 (upval)
				if Input.UserInputType == Enum.UserInputType.Touch then
					local Position = Input.Position
					local IsYBelow = nil
					
					if isShown(ScrollingFrame) then
						local AbsolutePosition = ScrollingFrame.AbsolutePosition
						local AbsoluteSize = ScrollingFrame.AbsoluteSize
						IsYBelow = AbsolutePosition.X <= Position.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and (AbsolutePosition.Y <= Position.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y))
					else
						IsYBelow = false
					end
					if IsYBelow then
						UseRefResult11.current[Input] = true
						
						if next(UseRefResult11.current) == nil then
							UseRefResult12.current = true
							UseRefResult13.current = ScrollingFrame.CanvasPosition.Y
							
							if FFlagSnapScrollInputImprovementsModule and UseRefResult14 then
								local Current = UseRefResult14.current
								Current.interruptedTarget = if UseRefResult7.current then UseRefResult1.current else nil
								Current.interruptedFromGesture = Current.springFromGesture
							end
							UseResult2()
						end
						return
					end
				end
			end)
			local InputEndedConnection = UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: UseRefResult11 (upval), UseRefResult12 (upval), ScrollingFrame (copy), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (upval), UseResult5 (upval), UseRefResult13 (upval)
				if not UseRefResult11.current[Input] then return end
				UseRefResult11.current[Input] = nil
				
				if next(UseRefResult11.current) ~= nil then return end
				UseRefResult12.current = false
				local Negated = -ScrollingFrame:GetScrollVelocity().Y
				
				if FFlagSnapScrollInputImprovementsModule and UseRefResult14 then
					local Current = UseRefResult14.current
					UseResult5(UseRefResult13.current, ScrollingFrame.CanvasPosition.Y, Negated, Current.interruptedTarget, Current.interruptedFromGesture)
					Current.springFromGesture = true
					
					return
				else
					UseResult5(UseRefResult13.current, ScrollingFrame.CanvasPosition.Y, Negated)
				end
			end)
			
			return function()
				-- upvalues: InputBeganConnection (copy), InputEndedConnection (copy), UseRefResult11 (upval), UseRefResult12 (upval)
				InputBeganConnection:Disconnect()
				InputEndedConnection:Disconnect()
				UseRefResult11.current = {}
				UseRefResult12.current = false
			end
		end, {
			ScrollingFrame,
			NativeScrollEnabled,
			UseResult5,
			UseResult2
		})
	end
	if not FFlagSnapScrollInputModeSwitchFixModule then
		ReactModule.useEffect(function()
			-- upvalues: ScrollingFrame (copy), NativeScrollEnabled (copy), UserInputService (upval), isShown (upval), UseRefResult16 (copy), UseResult3 (copy), UseRefResult1 (copy)
			if not ScrollingFrame or NativeScrollEnabled then return end
			local InputChangedConnection = UserInputService.InputChanged:Connect(function(Input)
				-- upvalues: ScrollingFrame (copy), isShown (upval), UseRefResult16 (upval), UseResult3 (upval), UseRefResult1 (upval)
				if Input.UserInputType == Enum.UserInputType.MouseWheel then
					local Position = Input.Position
					local IsYBelow = nil
					
					if isShown(ScrollingFrame) then
						local AbsolutePosition = ScrollingFrame.AbsolutePosition
						local AbsoluteSize = ScrollingFrame.AbsoluteSize
						IsYBelow = AbsolutePosition.X <= Position.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and (AbsolutePosition.Y <= Position.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y))
					else
						IsYBelow = false
					end
					if IsYBelow then
						local ClockTime = os.clock()
						local IsClockTimeAbove = ClockTime - UseRefResult16.current > 0.3
						UseRefResult16.current = ClockTime
						local Z: number = Input.Position.Z
						
						if IsClockTimeAbove and Z ~= 0 then
							UseResult3(UseRefResult1.current + (if Z > 0 then -1 else 1), 0)
						end
						return
					end
				end
			end)
			
			return function()
				-- upvalues: InputChangedConnection (copy)
				InputChangedConnection:Disconnect()
			end
		end, { ScrollingFrame, NativeScrollEnabled, UseResult3 })
	end
	if FFlagSnapScrollInputModeSwitchFixModule then
		ReactModule.useEffect(function()
			-- upvalues: ScrollingFrame (copy), UseRefResult11 (copy), NativeScrollEnabled (copy), IsNativeScrollFollowsTouch (copy), UseRefResult12 (copy), UseRefResult13 (copy), UseRefResult15 (copy), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (copy), UseRefResult7 (copy), UseRefResult1 (copy), UseResult2 (copy), UseResult5 (copy), UserInputService (upval), isShown (upval), UseResult3 (copy), UseRefResult16 (copy)
			if not ScrollingFrame then return end
			UseRefResult11.current = {}
			
			local function _()
				-- upvalues: NativeScrollEnabled (upval), IsNativeScrollFollowsTouch (upval), UseRefResult11 (upval)
				return NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil
			end
			
			local _ = function()
				-- upvalues: IsNativeScrollFollowsTouch (upval), ScrollingFrame (copy), NativeScrollEnabled (upval), UseRefResult11 (upval)
				if IsNativeScrollFollowsTouch then
					ScrollingFrame.ScrollingEnabled = NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil
				end
			end
			
			if IsNativeScrollFollowsTouch then
				ScrollingFrame.ScrollingEnabled = NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil
			end
			local Current = 0
			
			local _ = function()
				-- upvalues: UseRefResult12 (upval), UseRefResult13 (upval), ScrollingFrame (copy), Current (ref), UseRefResult15 (upval), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (upval), UseRefResult7 (upval), UseRefResult1 (upval), UseResult2 (upval)
				UseRefResult12.current = true
				UseRefResult13.current = ScrollingFrame.CanvasPosition.Y
				Current = UseRefResult15.current
				
				if FFlagSnapScrollInputImprovementsModule and UseRefResult14 then
					local Current1 = UseRefResult14.current
					Current1.interruptedTarget = if UseRefResult7.current then UseRefResult1.current else nil
					Current1.interruptedFromGesture = Current1.springFromGesture
				end
				UseResult2()
			end
			
			local _ = function(p1)
				-- upvalues: FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (upval), UseResult5 (upval), UseRefResult13 (upval), ScrollingFrame (copy)
				if FFlagSnapScrollInputImprovementsModule and UseRefResult14 then
					local Current = UseRefResult14.current
					UseResult5(UseRefResult13.current, ScrollingFrame.CanvasPosition.Y, p1, Current.interruptedTarget, Current.interruptedFromGesture)
					Current.springFromGesture = true
					
					return
				else
					UseResult5(UseRefResult13.current, ScrollingFrame.CanvasPosition.Y, p1)
				end
			end
			
			local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
				-- upvalues: ScrollingFrame (copy), isShown (upval), UseRefResult11 (upval), IsNativeScrollFollowsTouch (upval), NativeScrollEnabled (upval), UseRefResult12 (upval), UseRefResult13 (upval), Current (ref), UseRefResult15 (upval), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (upval), UseRefResult7 (upval), UseRefResult1 (upval), UseResult2 (upval)
				if Input.UserInputType == Enum.UserInputType.Touch then
					local Position = Input.Position
					local IsYBelow = nil
					
					if isShown(ScrollingFrame) then
						local AbsolutePosition = ScrollingFrame.AbsolutePosition
						local AbsoluteSize = ScrollingFrame.AbsoluteSize
						IsYBelow = AbsolutePosition.X <= Position.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and (AbsolutePosition.Y <= Position.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y))
					else
						IsYBelow = false
					end
					if IsYBelow then
						local NoNextEntry = next(UseRefResult11.current) == nil
						UseRefResult11.current[Input] = true
						
						if IsNativeScrollFollowsTouch then
							ScrollingFrame.ScrollingEnabled = NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil
						end
						if NoNextEntry and (NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil) then
							UseRefResult12.current = true
							UseRefResult13.current = ScrollingFrame.CanvasPosition.Y
							Current = UseRefResult15.current
							
							if FFlagSnapScrollInputImprovementsModule and UseRefResult14 then
								local Current1 = UseRefResult14.current
								Current1.interruptedTarget = if UseRefResult7.current then UseRefResult1.current else nil
								Current1.interruptedFromGesture = Current1.springFromGesture
							end
							UseResult2()
						end
						return
					end
				end
			end)
			local InputEndedConnection = UserInputService.InputEnded:Connect(function(Input)
				-- upvalues: UseRefResult11 (upval), ScrollingFrame (copy), IsNativeScrollFollowsTouch (upval), NativeScrollEnabled (upval), UseRefResult12 (upval), Current (ref), UseRefResult15 (upval), UseResult3 (upval), UseRefResult1 (upval), FFlagSnapScrollInputImprovementsModule (upval), UseRefResult14 (upval), UseResult5 (upval), UseRefResult13 (upval)
				if not UseRefResult11.current[Input] then return end
				UseRefResult11.current[Input] = nil
				
				if next(UseRefResult11.current) ~= nil then return end
				local Negated = -ScrollingFrame:GetScrollVelocity().Y
				
				if IsNativeScrollFollowsTouch then
					ScrollingFrame.ScrollingEnabled = NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil
				end
				if not UseRefResult12.current then return end
				UseRefResult12.current = false
				
				if Current ~= UseRefResult15.current then
					UseResult3(UseRefResult1.current, 0)
					
					return
				end
				if FFlagSnapScrollInputImprovementsModule and UseRefResult14 then
					local Current1 = UseRefResult14.current
					UseResult5(UseRefResult13.current, ScrollingFrame.CanvasPosition.Y, Negated, Current1.interruptedTarget, Current1.interruptedFromGesture)
					Current1.springFromGesture = true
					
					return
				else
					UseResult5(UseRefResult13.current, ScrollingFrame.CanvasPosition.Y, Negated)
				end
			end)
			local InputChangedConnection = UserInputService.InputChanged:Connect(function(Input)
				-- upvalues: ScrollingFrame (copy), isShown (upval), NativeScrollEnabled (upval), IsNativeScrollFollowsTouch (upval), UseRefResult11 (upval), UseRefResult16 (upval), UseResult3 (upval), UseRefResult1 (upval)
				if Input.UserInputType == Enum.UserInputType.MouseWheel then
					local Position = Input.Position
					local IsYBelow = nil
					
					if isShown(ScrollingFrame) then
						local AbsolutePosition = ScrollingFrame.AbsolutePosition
						local AbsoluteSize = ScrollingFrame.AbsoluteSize
						IsYBelow = AbsolutePosition.X <= Position.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and (AbsolutePosition.Y <= Position.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y))
					else
						IsYBelow = false
					end
					if IsYBelow then
						if NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil then return end
						local ClockTime = os.clock()
						local IsClockTimeAbove = ClockTime - UseRefResult16.current > 0.3
						UseRefResult16.current = ClockTime
						local Z: number = Input.Position.Z
						
						if IsClockTimeAbove and Z ~= 0 then
							UseResult3(UseRefResult1.current + (if Z > 0 then -1 else 1), 0)
						end
						return
					end
				end
			end)
			
			return function()
				-- upvalues: InputBeganConnection (copy), InputEndedConnection (copy), InputChangedConnection (copy), UseRefResult11 (upval), UseRefResult12 (upval), IsNativeScrollFollowsTouch (upval), ScrollingFrame (copy), NativeScrollEnabled (upval)
				InputBeganConnection:Disconnect()
				InputEndedConnection:Disconnect()
				InputChangedConnection:Disconnect()
				UseRefResult11.current = {}
				UseRefResult12.current = false
				
				if IsNativeScrollFollowsTouch then
					ScrollingFrame.ScrollingEnabled = NativeScrollEnabled or IsNativeScrollFollowsTouch and next(UseRefResult11.current) ~= nil
				end
			end
		end, {
			ScrollingFrame, NativeScrollEnabled, IsNativeScrollFollowsTouch, UseResult5,
			UseResult3, UseResult2
		})
	end
	ReactModule.useEffect(function()
		-- upvalues: ScrollingFrame (copy), UseRefResult10 (copy), UseRefResult12 (copy), UseRefResult7 (copy), UseRefResult15 (copy), UseRefResult (copy), UseResult5 (copy), SnapMathModule (upval), UseRefResult1 (copy)
		if not ScrollingFrame then return end
		local Connection = ScrollingFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			-- upvalues: UseRefResult10 (upval), ScrollingFrame (copy), UseRefResult12 (upval), UseRefResult7 (upval), UseRefResult15 (upval), UseRefResult (upval), UseResult5 (upval), SnapMathModule (upval), UseRefResult1 (upval)
			local Current = UseRefResult10.current
			local Y = ScrollingFrame.CanvasPosition.Y
			
			if not UseRefResult12.current and UseRefResult7.current == nil and (Current == nil or math.abs(Y - Current) >= 0.5) then
				UseRefResult15.current += 1
				local Current1 = UseRefResult15.current
				task.delay(0.15, function()
					-- upvalues: Current1 (copy), UseRefResult15 (upval), UseRefResult12 (upval), UseRefResult (upval), UseResult5 (upval), SnapMathModule (upval), UseRefResult1 (upval), ScrollingFrame (upval)
					if Current1 == UseRefResult15.current and not UseRefResult12.current then
						UseResult5(SnapMathModule.offsetForIndex(UseRefResult1.current, UseRefResult.current.distanceBetweenItemStarts), ScrollingFrame.CanvasPosition.Y, 0)
						
						return
					end
				end)
				
				return
			end
		end)
		
		return function()
			-- upvalues: Connection (copy), UseRefResult15 (upval)
			Connection:Disconnect()
			UseRefResult15.current += 1
		end
	end, { ScrollingFrame, UseResult5 })
	
	return {
		getActiveIndex = ReactModule.useCallback(function()
			-- upvalues: UseRefResult2 (copy)
			return UseRefResult2.current
		end, {}),
		getTargetIndex = if FFlagSnapScrollFocusNavInputModule then ReactModule.useCallback(function()
			-- upvalues: UseRefResult1 (copy)
			return UseRefResult1.current
		end, {}) else nil,
		scrollToIndex = UseResult4
	}
end