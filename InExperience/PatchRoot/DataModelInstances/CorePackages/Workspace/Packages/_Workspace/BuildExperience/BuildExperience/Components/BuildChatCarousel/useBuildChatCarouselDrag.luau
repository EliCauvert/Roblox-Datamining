-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)

local function isPointerPress(Input): boolean
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local function createDragTracker()
	local v1 = nil
	local v2 = 0
	local v3 = 0
	local v4 = 0
	local v5 = 0
	local v6 = 0
	
	return {
		begin = function(X, p1)
			-- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref)
			v1 = X
			v2 = X
			v3 = p1
			v4 = X
			v5 = p1
			v6 = 0
		end,
		move = function(X, p1)
			-- upvalues: v1 (ref), v5 (ref), v6 (ref), v4 (ref), v2 (ref), v3 (ref)
			local v7 = v1
			
			if v7 == nil then
				return 0
			end
			local A = p1 - v5
			
			if A >= 0.004166666666666667 then
				v6 = (X - v4) / A
				v4 = X
				v5 = p1
			end
			v2 = X
			v3 = p1
			
			return X - v7
		end,
		finish = function(p1)
			-- upvalues: v1 (ref), v3 (ref), v6 (ref), v2 (ref)
			local v7 = v1
			v1 = nil
			
			if v7 == nil then
				return 0, 0
			else
				return v2 - v7, if p1 - v3 > 0.1 then 0 else v6
			end
		end,
		isActive = function(): boolean
			-- upvalues: v1 (ref)
			return v1 ~= nil
		end
	}
end

return function(Current, p1, p2)
	-- upvalues: UserInputService (copy), ReactModule (copy), createDragTracker (copy)
	local p3 = p1 or UserInputService
	local Callback = p2 or os.clock
	local UseMemoResult = ReactModule.useMemo(createDragTracker, {})
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(0)
	local UseRefResult2 = ReactModule.useRef(0)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(Current)
	UseRefResult4.current = Current
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), UseRefResult (copy), Callback (copy), UseRefResult4 (copy), p3 (copy), UseRefResult3 (copy), UseRefResult1 (copy), UseRefResult2 (copy)
		local InputChangedConnection = p3.InputChanged:Connect(function(Input)
			-- upvalues: UseRefResult (upval), p3 (upval), UseMemoResult (upval), Callback (upval), UseRefResult4 (upval), UseRefResult3 (upval), UseRefResult1 (upval), UseRefResult2 (upval)
			local Current = UseRefResult.current
			
			if Current == nil then return end
			local IsUserInputTypeMatch: boolean = Current.UserInputType == Enum.UserInputType.MouseButton1 and Input.UserInputType == Enum.UserInputType.MouseMovement
			
			if not IsUserInputTypeMatch and Input ~= Current then return end
			if not IsUserInputTypeMatch or p3:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
				if UseRefResult3.current == false then return end
				if UseRefResult3.current == nil then
					local AbsoluteX = math.abs(Input.Position.X - UseRefResult1.current)
					local AbsoluteY = math.abs(Input.Position.Y - UseRefResult2.current)
					
					if math.max(AbsoluteX, AbsoluteY) < 8 or AbsoluteX == AbsoluteY then return end
					UseRefResult3.current = AbsoluteY < AbsoluteX
					
					if not UseRefResult3.current then return end
				end
				UseRefResult4.current.onDragChanged(UseMemoResult.move(Input.Position.X, Callback()))
			elseif UseMemoResult.isActive() then
				UseRefResult.current = nil
				local FinishResult, FinishResult2 = UseMemoResult.finish(Callback())
				UseRefResult4.current.onDragEnded(FinishResult, FinishResult2)
			end
		end)
		local InputEndedConnection = p3.InputEnded:Connect(function(Input)
			-- upvalues: UseRefResult (upval), UseMemoResult (upval), Callback (upval), UseRefResult4 (upval)
			local Current = UseRefResult.current
			
			if Current == nil then return end
			local IsUserInputTypeMatch: boolean = Current.UserInputType == Enum.UserInputType.MouseButton1 and Input.UserInputType == Enum.UserInputType.MouseButton1
			
			if Input == Current or IsUserInputTypeMatch then
				if not UseMemoResult.isActive() then return end
				UseRefResult.current = nil
				local FinishResult, FinishResult2 = UseMemoResult.finish(Callback())
				UseRefResult4.current.onDragEnded(FinishResult, FinishResult2)
			end
		end)
		local WindowFocusReleasedConnection = p3.WindowFocusReleased:Connect(function()
			-- upvalues: UseMemoResult (upval), UseRefResult (upval), Callback (upval), UseRefResult4 (upval)
			if UseMemoResult.isActive() then
				UseRefResult.current = nil
				local FinishResult, FinishResult2 = UseMemoResult.finish(Callback())
				UseRefResult4.current.onDragEnded(FinishResult, FinishResult2)
			end
		end)
		
		return function()
			-- upvalues: InputChangedConnection (copy), InputEndedConnection (copy), WindowFocusReleasedConnection (copy), UseRefResult (upval), UseMemoResult (upval), Callback (upval)
			InputChangedConnection:Disconnect()
			InputEndedConnection:Disconnect()
			WindowFocusReleasedConnection:Disconnect()
			UseRefResult.current = nil
			UseMemoResult.finish(Callback())
		end
	end, { UseMemoResult, p3, Callback })
	
	return ReactModule.useCallback(function(_, Input)
		-- upvalues: UseRefResult (copy), UseMemoResult (copy), Callback (copy), UseRefResult4 (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult3 (copy)
		if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
		if UseRefResult.current ~= nil then
			local FinishResult, FinishResult2 = UseMemoResult.finish(Callback())
			UseRefResult.current = nil
			UseRefResult4.current.onDragEnded(FinishResult, FinishResult2)
		end
		UseRefResult.current = Input
		UseRefResult1.current = Input.Position.X
		UseRefResult2.current = Input.Position.Y
		UseRefResult3.current = nil
		UseMemoResult.begin(Input.Position.X, Callback())
		UseRefResult4.current.onDragStarted()
	end, { UseMemoResult, Callback })
end