local Parent = script:FindFirstAncestor("React").Parent.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

local function _(ScrollFrame)
	return if ScrollFrame.ScrollingDirection == Enum.ScrollingDirection.Y then ScrollFrame.CanvasPosition.Y else ScrollFrame.CanvasPosition.X
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), GetRuntimeHostFunction (copy), HostFlagsModule (copy)
	local UseRefResult = TypedReactModule.useRef(0)
	local UseRefResult1 = TypedReactModule.useRef(0)
	local UseRefResult2 = TypedReactModule.useRef(nil)
	local UseRefResult3 = TypedReactModule.useRef(nil)
	local UseRefResult4 = TypedReactModule.useRef(0)
	local UseRefResult5 = TypedReactModule.useRef(0)
	local UseRefResult6 = TypedReactModule.useRef(nil)
	local UseRefResult7 = TypedReactModule.useRef(p1.onScrollStart)
	UseRefResult7.current = p1.onScrollStart
	local UseRefResult8 = TypedReactModule.useRef(p1.onScrollSettled)
	UseRefResult8.current = p1.onScrollSettled
	TypedReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy), UseRefResult1 (copy), UseRefResult4 (copy), UseRefResult2 (copy), UseRefResult5 (copy), GetRuntimeHostFunction (upval), UseRefResult6 (copy), HostFlagsModule (upval), UseRefResult8 (copy), UseRefResult7 (copy), UseRefResult3 (copy)
		local SendScrollEventFunction = p1.sendScrollEvent
		
		local function _(p2)
			-- upvalues: UseRefResult (upval), UseRefResult1 (upval), SendScrollEventFunction (copy), UseRefResult4 (upval)
			local CurrentDelta = UseRefResult.current - UseRefResult1.current
			
			if CurrentDelta == 0 then return end
			if SendScrollEventFunction then
				SendScrollEventFunction(CurrentDelta, p2 - UseRefResult4.current, UseRefResult1.current)
			end
		end
		
		local _ = function()
			-- upvalues: UseRefResult2 (upval)
			local Current = UseRefResult2.current
			
			if Current then
				Current:Disconnect()
			end
			UseRefResult2.current = nil
		end
		
		local function captureFrameUpdate()
			-- upvalues: p1 (upval), UseRefResult2 (upval), UseRefResult5 (upval), UseRefResult (upval), UseRefResult1 (upval), SendScrollEventFunction (copy), UseRefResult4 (upval), GetRuntimeHostFunction (upval), UseRefResult6 (upval), HostFlagsModule (upval), UseRefResult8 (upval)
			local Current = if p1.scrollingFrameRef then p1.scrollingFrameRef.current else nil
			
			if Current then
				local NowResult = GetRuntimeHostFunction().clock.now()
				local NowResultDelta = NowResult - UseRefResult4.current
				local Y = if Current.ScrollingDirection == Enum.ScrollingDirection.Y then Current.CanvasPosition.Y else Current.CanvasPosition.X
				local CurrentDelta = UseRefResult.current - UseRefResult1.current
				local YDelta = Y - UseRefResult.current
				
				if UseRefResult6.current or YDelta ~= 0 then
					if UseRefResult6.current and YDelta ~= 0 then
						UseRefResult6.current = nil
					end
				else
					UseRefResult6.current = UseRefResult5.current
				end
				local Current1 = UseRefResult6.current
				
				if Current1 and Current1 + HostFlagsModule().FIntScrollDetectorDelayMillis / 1000 < NowResult then
					UseRefResult.current = Y
					local Current2 = UseRefResult2.current
					
					if Current2 then
						Current2:Disconnect()
					end
					UseRefResult2.current = nil
					local CurrentDelta1 = UseRefResult.current - UseRefResult1.current
					
					if CurrentDelta1 ~= 0 and SendScrollEventFunction then
						SendScrollEventFunction(CurrentDelta1, Current1 - UseRefResult4.current, UseRefResult1.current)
					end
					local CurrentFunction: (any) -> () = UseRefResult8.current
					
					if CurrentFunction then
						CurrentFunction(UseRefResult.current - UseRefResult1.current)
					end
					UseRefResult1.current = Y
					
					return
				else
					if CurrentDelta == 0 or YDelta == 0 or math.sign(CurrentDelta) == math.sign(YDelta) then
						if not Current1 and HostFlagsModule().FIntScrollDetectorTimeThresholdMillis / 1000 <= NowResultDelta then
							UseRefResult.current = Y
							local CurrentDelta2 = UseRefResult.current - UseRefResult1.current
							
							if CurrentDelta2 ~= 0 and SendScrollEventFunction then
								SendScrollEventFunction(CurrentDelta2, NowResult - UseRefResult4.current, UseRefResult1.current)
							end
							UseRefResult1.current = Y
							UseRefResult4.current = NowResult
						end
					else
						local Current3 = UseRefResult5.current
						local CurrentDelta3 = UseRefResult.current - UseRefResult1.current
						
						if CurrentDelta3 ~= 0 and SendScrollEventFunction then
							SendScrollEventFunction(CurrentDelta3, Current3 - UseRefResult4.current, UseRefResult1.current)
						end
						UseRefResult1.current = UseRefResult.current
						UseRefResult4.current = UseRefResult5.current
					end
					UseRefResult.current = Y
					UseRefResult5.current = NowResult
					
					return
				end
			else
				local Current1 = UseRefResult2.current
				
				if Current1 then
					Current1:Disconnect()
				end
				UseRefResult2.current = nil
				local Current4 = UseRefResult5.current
				local CurrentDelta1 = UseRefResult.current - UseRefResult1.current
				
				if CurrentDelta1 == 0 then return end
				if SendScrollEventFunction then
					SendScrollEventFunction(CurrentDelta1, Current4 - UseRefResult4.current, UseRefResult1.current)
				end
			end
		end
		
		local function canvasPositionChanged()
			-- upvalues: UseRefResult2 (upval), UseRefResult4 (upval), GetRuntimeHostFunction (upval), UseRefResult5 (upval), UseRefResult1 (upval), UseRefResult (upval), UseRefResult6 (upval), UseRefResult7 (upval), captureFrameUpdate (copy)
			if not UseRefResult2.current then
				UseRefResult4.current = GetRuntimeHostFunction().clock.now()
				UseRefResult5.current = UseRefResult4.current
				UseRefResult1.current = UseRefResult.current
				UseRefResult6.current = nil
				local CurrentFunction: () -> () = UseRefResult7.current
				
				if CurrentFunction then
					CurrentFunction()
				end
				UseRefResult2.current = game:GetService("RunService").Stepped:Connect(function()
					-- upvalues: captureFrameUpdate (upval)
					captureFrameUpdate()
				end)
			end
		end
		
		local Connection = nil
		local Current = if p1.scrollingFrameRef then p1.scrollingFrameRef.current else nil
		
		if Current and UseRefResult3.current ~= Current then
			UseRefResult.current = if Current.ScrollingDirection == Enum.ScrollingDirection.Y then Current.CanvasPosition.Y else Current.CanvasPosition.X
			Connection = Current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				-- upvalues: canvasPositionChanged (copy)
				canvasPositionChanged()
			end)
			UseRefResult3.current = Current
		end
		return function()
			-- upvalues: Connection (ref), UseRefResult2 (upval), UseRefResult5 (upval), UseRefResult (upval), UseRefResult1 (upval), SendScrollEventFunction (copy), UseRefResult4 (upval), UseRefResult8 (upval), p1 (upval), UseRefResult3 (upval)
			if Connection then
				Connection:Disconnect()
			end
			Connection = nil
			local Current = UseRefResult2.current
			
			if Current then
				Current:Disconnect()
				UseRefResult2.current = nil
				local Current1 = UseRefResult5.current
				local CurrentDelta = UseRefResult.current - UseRefResult1.current
				
				if CurrentDelta ~= 0 and SendScrollEventFunction then
					SendScrollEventFunction(CurrentDelta, Current1 - UseRefResult4.current, UseRefResult1.current)
				end
				local CurrentFunction: (any) -> () = UseRefResult8.current
				
				if CurrentFunction then
					CurrentFunction(UseRefResult.current - UseRefResult1.current)
				end
			end
			UseRefResult2.current = nil
			
			if not p1.scrollingFrameRef or not p1.scrollingFrameRef.current then
				UseRefResult3.current = nil
			end
		end
	end, { p1.scrollingFrameRef })
	
	return nil
end)