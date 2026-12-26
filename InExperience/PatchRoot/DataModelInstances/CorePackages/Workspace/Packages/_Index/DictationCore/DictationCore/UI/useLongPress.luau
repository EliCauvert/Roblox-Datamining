-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local UserInputService = game:GetService("UserInputService")
local ReactModule = require(script:FindFirstAncestor("DictationCore").Parent.React)

local function isPointerInput(Input): boolean --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local function isGamepadActivation(Input): boolean --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	return Input.KeyCode == Enum.KeyCode.ButtonA
end

local function isGestureInput(Input): boolean
	-- upvalues: UserInputService (copy), isPointerInput (copy), isGamepadActivation (copy)
	return isPointerInput(Input) or (UserInputService.GamepadEnabled and isGamepadActivation(Input) or false)
end

return function(p1)
	-- upvalues: ReactModule (copy), UserInputService (copy)
	local OnLongPressFunction = p1.onLongPress
	local OnTapFunction = p1.onTap
	local ThresholdSeconds = p1.thresholdSeconds or 0.5
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			local Current = UseRefResult.current
			
			if Current ~= nil then
				pcall(task.cancel, Current)
				UseRefResult.current = nil
			end
		end
	end, {})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), OnTapFunction (copy)
		if UseRefResult1.current then
			UseRefResult1.current = false
			
			return
		end
		if OnTapFunction ~= nil then
			OnTapFunction()
		end
	end, { OnTapFunction })
	local UseResult1 = ReactModule.useCallback(function(_, Input)
		-- upvalues: OnLongPressFunction (copy), UserInputService (upval), UseRefResult (copy), UseRefResult1 (copy), ThresholdSeconds (copy)
		if OnLongPressFunction == nil or Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch and ((not UserInputService.GamepadEnabled or Input.KeyCode ~= Enum.KeyCode.ButtonA) and true) then return end
		local Current = UseRefResult.current
		
		if Current ~= nil then
			pcall(task.cancel, Current)
			UseRefResult.current = nil
		end
		UseRefResult1.current = false
		UseRefResult.current = task.delay(ThresholdSeconds, function()
			-- upvalues: UseRefResult (upval), UseRefResult1 (upval), OnLongPressFunction (upval)
			UseRefResult.current = nil
			UseRefResult1.current = true
			
			if OnLongPressFunction ~= nil then
				OnLongPressFunction()
			end
		end)
	end, { OnLongPressFunction, ThresholdSeconds })
	local UseResult2 = ReactModule.useCallback(function(_, Input)
		-- upvalues: OnLongPressFunction (copy), UserInputService (upval), UseRefResult (copy)
		if OnLongPressFunction == nil or Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch and ((not UserInputService.GamepadEnabled or Input.KeyCode ~= Enum.KeyCode.ButtonA) and true) then return end
		local Current = UseRefResult.current
		
		if Current ~= nil then
			pcall(task.cancel, Current)
			UseRefResult.current = nil
		end
	end, { OnLongPressFunction })
	
	return if OnLongPressFunction == nil then nil else {
		[ReactModule.Event.Activated] = UseResult,
		[ReactModule.Event.InputBegan] = UseResult1,
		[ReactModule.Event.InputEnded] = UseResult2
	}
end