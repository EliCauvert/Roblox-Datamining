-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local ReactModule = require(script:FindFirstAncestor("RobloxAppHooks").Parent.React)
local UserScrollInputModule = require(script.Parent.userScrollInput)
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

return function(p1)
	-- upvalues: ReactModule (copy), UserInputService (copy), UserScrollInputModule (copy), RunService (copy)
	local Enabled = p1.enabled
	local Ready = p1.ready
	local ScrollToFunction = p1.scrollTo
	local ScrollingFrameRef = p1.scrollingFrameRef
	local TargetRef = p1.targetRef
	local IsScrollingDirectionMatch = p1.scrollingDirection == Enum.ScrollingDirection.X
	local Timeout = p1.timeout or 10
	local RequestKey = p1.requestKey
	local UseRefResult = ReactModule.useRef(Enabled)
	local UseRefResult1 = ReactModule.useRef(RequestKey)
	ReactModule.useEffect(function()
		-- upvalues: RequestKey (copy), UseRefResult1 (copy), UseRefResult (copy), Enabled (copy), UserInputService (upval), UserScrollInputModule (upval), Ready (copy), IsScrollingDirectionMatch (copy), Timeout (copy), RunService (upval), ScrollingFrameRef (copy), TargetRef (copy), ScrollToFunction (copy)
		if RequestKey ~= UseRefResult1.current then
			UseRefResult1.current = RequestKey
			UseRefResult.current = true
		end
		if not Enabled then
			UseRefResult.current = false
		end
		if not UseRefResult.current then
			return nil
		end
		local List = {}
		local SpawnedThread = nil
		
		local function cleanup() --[[ Line: 48 | Recovered 5 calls inlined by the compiler ]]
			-- upvalues: List (copy), SpawnedThread (ref)
			for _, Connection in List do
				Connection:Disconnect()
			end
			if SpawnedThread then
				task.cancel(SpawnedThread)
				SpawnedThread = nil
			end
		end
		
		local function finish() --[[ Line: 57 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: UseRefResult (upval), List (copy), SpawnedThread (ref), cleanup (copy)
			UseRefResult.current = false
			cleanup()
		end
		
		table.insert(List, UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: UserScrollInputModule (upval), UseRefResult (upval), List (copy), SpawnedThread (ref), cleanup (copy), finish (copy)
			if UserScrollInputModule.isUserInput(Input) then
				finish()
			end
		end))
		table.insert(List, UserInputService.InputChanged:Connect(function(Input)
			-- upvalues: UserScrollInputModule (upval), UseRefResult (upval), List (copy), SpawnedThread (ref), cleanup (copy), finish (copy)
			if UserScrollInputModule.isUserScroll(Input) then
				finish()
			end
		end))
		
		if Ready then
			local function getAxis(AbsolutePosition) --[[ Line: 80 | Recovered 6 calls inlined by the compiler ]]
				-- upvalues: IsScrollingDirectionMatch (upval)
				return if IsScrollingDirectionMatch then AbsolutePosition.X else AbsolutePosition.Y
			end
			
			SpawnedThread = task.spawn(function()
				-- upvalues: Timeout (upval), RunService (upval), ScrollingFrameRef (upval), TargetRef (upval), IsScrollingDirectionMatch (upval), SpawnedThread (ref), UseRefResult (upval), List (copy), ScrollToFunction (upval), cleanup (copy), getAxis (copy), finish (copy)
				local v1: number? = nil
				local v2: number? = nil
				local v3: number? = nil
				local NewDeltaTime = 0
				local Current = nil
				local Current1 = nil
				while NewDeltaTime < Timeout do
					NewDeltaTime += RunService.Heartbeat:Wait()
					Current = ScrollingFrameRef.current
					Current1 = TargetRef.current
					
					if not Current or not Current1 then
						v1 = nil
						v2 = nil
						v3 = nil
						continue
					end
					local AbsolutePosition = Current1.AbsolutePosition
					local AbsolutePosition1 = Current.AbsolutePosition
					local AxisDelta = getAxis(AbsolutePosition) - getAxis(AbsolutePosition1)
					local CanvasPosition = Current.CanvasPosition
					local NewAxisDelta = AxisDelta + getAxis(CanvasPosition)
					local AbsoluteSize = Current1.AbsoluteSize
					local Axis = getAxis(AbsoluteSize)
					local AbsoluteCanvasSize = Current.AbsoluteCanvasSize
					local Axis1 = getAxis(AbsoluteCanvasSize)
					local Flag = false
					
					if Axis > 0 then
						Flag = false
						local AbsoluteWindowSize = Current.AbsoluteWindowSize
						
						if getAxis(AbsoluteWindowSize) > 0 then
							Flag = Axis1 + 1 >= NewAxisDelta + Axis
						end
					end
					if Flag and NewAxisDelta == v1 and Axis == v2 and Axis1 == v3 then
						SpawnedThread = nil
						finish()
						ScrollToFunction(Current, Current1)
						
						return
					end
					if Flag then
						v1 = NewAxisDelta
						v2 = Axis
						v3 = Axis1
					else
						v1 = nil
						v2 = nil
						v3 = nil
					end
				end
				SpawnedThread = nil
				finish()
			end)
		end
		return cleanup
	end, {
		Enabled, Ready, ScrollToFunction, IsScrollingDirectionMatch, Timeout,
		RequestKey
	})
end